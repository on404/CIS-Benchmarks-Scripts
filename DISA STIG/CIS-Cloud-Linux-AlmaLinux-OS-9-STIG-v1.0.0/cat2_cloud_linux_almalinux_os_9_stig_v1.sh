#!/usr/bin/env bash
# CIS Cloud Linux AlmaLinux OS 9 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh                             list the settings, change nothing
#   ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='almalinux'; WANT_VERSION='9'
NAME='cat2_cloud_linux_almalinux_os_9_stig_v1'; PRODUCT='Cloud Linux AlmaLinux OS 9 STIG'
need() { [ -n "$2" ] || { echo "$1 needs a value"; exit 2; }; }
while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --show) SHOW=1 ;;
        --check|--audit) CHECK=1 ;;
        --undo) need "$1" "$2"; UNDO="${2%/}"; case "$UNDO" in /*) ;; *) UNDO="$PWD/$UNDO" ;; esac; shift ;;
        --no-backup) BACKUP=0 ;;
        --backup-path)
            need "$1" "$2"
            case "$2" in
                *" "*|*"	"*) echo "--backup-path cannot contain spaces"; exit 2 ;;
                /?*) EXTRA_ROOTS="$EXTRA_ROOTS ${2#/}" ;;
                *) echo "--backup-path needs a full path, such as /opt/app/conf"; exit 2 ;;
            esac
            shift ;;
        --force) FORCE=1 ;;
        --profile) need "$1" "$2"; PROFILE="$2"; shift ;;
        --only) need "$1" "$2"; ONLY="$ONLY$2 "; shift ;;
        --skip) need "$1" "$2"; SKIP="$SKIP$2 "; shift ;;
        -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
        *) echo "Unknown option: $1 (see --help)"; exit 2 ;;
    esac
    shift
done
case "$PROFILE" in ""|server|workstation|master|worker|edge) ;; *) echo "--profile must be server, workstation, master, worker or edge"; exit 2 ;; esac
if [ "$APPLY" = 1 ] && [ "$CHECK" = 1 ]; then echo "Use --apply or --check, not both."; exit 2; fi
STAMP=$(date +%Y%m%d-%H%M%S)

# Stop when this is not the system the benchmark is for
check_system() {
    local system id version match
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
        echo "This script is for $PRODUCT, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
}

# ---------------------------------------------------------------------------
# Small commands used by the settings (cis_add_lines) and by --check (the rest).
# They are plain sh, so they also work from settings that run under ksh.
write_helpers() {
    mkdir -p "$1" || exit 1
    cat > "$1/cis_add_lines" <<'CIS_HELPER'
#!/bin/sh
# cis_add_lines FILE LINE...  add each line to FILE unless the same line is already there
f=$1; shift
d=$(dirname "$f"); [ -d "$d" ] || mkdir -p "$d" || exit 1
for l in "$@"; do
    [ -n "$l" ] || continue
    if [ -f "$f" ] && grep -qxF -- "$l" "$f"; then continue; fi
    if [ -s "$f" ] && [ -n "$(tail -c 1 "$f")" ]; then printf '\n' >> "$f"; fi
    printf '%s\n' "$l" >> "$f" || exit 1
done
CIS_HELPER
    cat > "$1/cis_has_lines" <<'CIS_HELPER'
#!/bin/sh
# cis_has_lines FILE LINE...  pass when every line is in FILE
f=$1; shift; bad=0
for l in "$@"; do
    [ -n "$l" ] || continue
    if [ -f "$f" ] && grep -qxF -- "$l" "$f"; then :; else echo "$f does not have: $l"; bad=1; fi
done
exit $bad
CIS_HELPER
    cat > "$1/cis_mode" <<'CIS_HELPER'
#!/bin/sh
# cis_mode [-R] MODE PATH...  pass when each path has the mode chmod MODE gives, or a stricter one.
# MODE is octal (640, 0600) or symbolic (u-x,go-rwx).
set -f
rec=0; [ "$1" = -R ] && { rec=1; shift; }
spec=$1; shift; bad=0
for top in "$@"; do
    if [ ! -e "$top" ]; then echo "$top does not exist"; bad=1; continue; fi
    if [ "$rec" = 1 ]; then list=$(find "$top" 2>/dev/null); else list=$top; fi
    # split the list on new lines only, so paths with spaces stay whole
    IFS='
'
    for p in $list; do
        unset IFS
        out=$(ls -ldnL "$p" | awk -v spec="$spec" -v p="$p" '
        function bits(m,   i, o, s) {
            o = ""
            for (i = 0; i < 3; i++) {
                s = 0
                if (substr(m, 2 + i * 3, 1) == "r") s += 4
                if (substr(m, 3 + i * 3, 1) == "w") s += 2
                if (substr(m, 4 + i * 3, 1) ~ /[xst]/) s += 1
                o = o s
            }
            s = 0
            if (substr(m, 4, 1) ~ /[sS]/) s += 4
            if (substr(m, 7, 1) ~ /[sS]/) s += 2
            if (substr(m, 10, 1) ~ /[tT]/) s += 1
            return s o
        }
        function has(d, b) { return int(d / b) % 2 == 1 }
        { have = bits($1); fail = 0
          if (spec ~ /^[0-7]+$/) {
              m = spec; while (length(m) < 4) m = "0" m
              for (i = 1; i <= 4; i++) for (b = 4; b >= 1; b = b / 2)
                  if (has(substr(have, i, 1) + 0, b) && !has(substr(m, i, 1) + 0, b)) fail = 1
              want = m " or stricter"
          } else {
              n = split(spec, cl, ",")
              for (k = 1; k <= n; k++) {
                  c = cl[k]
                  if (!match(c, /[-+=]/)) { fail = 2; continue }
                  who = substr(c, 1, RSTART - 1); op = substr(c, RSTART, 1); what = substr(c, RSTART + 1)
                  if (who == "" || who ~ /a/) who = "ugo"
                  want_bits = 0
                  if (what ~ /r/) want_bits += 4
                  if (what ~ /w/) want_bits += 2
                  if (what ~ /x/) want_bits += 1
                  for (w = 1; w <= 3; w++) {
                      ch = substr("ugo", w, 1); if (index(who, ch) == 0) continue
                      d = substr(have, w + 1, 1) + 0
                      for (b = 4; b >= 1; b = b / 2) {
                          if (!has(want_bits, b)) { if (op == "=" && has(d, b)) fail = 1; continue }
                          if (op == "-" && has(d, b)) fail = 1
                          if ((op == "+" || op == "=") && !has(d, b)) fail = 1
                      }
                  }
              }
              want = spec
          }
          if (fail == 2) { print "cannot read the mode " spec; exit 1 }
          if (fail) { print p " has mode " have ", should be " want; exit 1 } }')
        [ -z "$out" ] || { echo "$out"; bad=1; }
    done
done
exit $bad
CIS_HELPER
    cat > "$1/cis_owner" <<'CIS_HELPER'
#!/bin/sh
# cis_owner [-R] USER GROUP PATH...  pass when each path has that owner and group (an empty value is not checked)
set -f
rec=0; [ "$1" = -R ] && { rec=1; shift; }
u=$1; g=$2; shift 2; bad=0
for top in "$@"; do
    if [ ! -e "$top" ]; then echo "$top does not exist"; bad=1; continue; fi
    if [ "$rec" = 1 ]; then list=$(find "$top" 2>/dev/null); else list=$top; fi
    # split the list on new lines only, so paths with spaces stay whole
    IFS='
'
    for p in $list; do
        unset IFS
        set -- $(ls -ldL "$p"); hu=$3; hg=$4
        set -- $(ls -ldnL "$p"); nu=$3; ng=$4
        if [ -n "$u" ] && [ "$u" != "$hu" ] && [ "$u" != "$nu" ]; then echo "$p is owned by $hu, should be $u"; bad=1; fi
        if [ -n "$g" ] && [ "$g" != "$hg" ] && [ "$g" != "$ng" ]; then echo "$p has group $hg, should be $g"; bad=1; fi
    done
done
exit $bad
CIS_HELPER
    cat > "$1/cis_svc" <<'CIS_HELPER'
#!/bin/sh
# cis_svc STATE UNIT...  STATE is enabled, disabled, masked, unmasked, running or stopped
s=$1; shift; bad=0
command -v systemctl >/dev/null 2>&1 || { echo "systemctl was not found"; exit 1; }
for u in "$@"; do
    en=$(systemctl is-enabled "$u" 2>/dev/null); ac=$(systemctl is-active "$u" 2>/dev/null)
    [ "$en" = not-found ] && en=""   # not installed: fine for disabled, masked and stopped
    case "$s" in
        enabled) case "$en" in enabled|enabled-runtime|static|alias|indirect|generated) ;; *) echo "$u is ${en:-not installed}, should be enabled"; bad=1 ;; esac ;;
        disabled) case "$en" in enabled|enabled-runtime) echo "$u is enabled, should be disabled"; bad=1 ;; esac ;;
        masked) case "$en" in masked|masked-runtime|"") ;; *) echo "$u is $en, should be masked"; bad=1 ;; esac ;;
        unmasked) case "$en" in masked|masked-runtime) echo "$u is masked"; bad=1 ;; esac ;;
        running) [ "$ac" = active ] || { echo "$u is ${ac:-not running}, should be running"; bad=1; } ;;
        stopped) [ "$ac" != active ] || { echo "$u is running, should be stopped"; bad=1; } ;;
    esac
done
exit $bad
CIS_HELPER
    cat > "$1/cis_pkg" <<'CIS_HELPER'
#!/bin/sh
# cis_pkg present|absent PACKAGE...
want=$1; shift; bad=0
installed() {
    if command -v dpkg-query >/dev/null 2>&1; then
        dpkg-query -W -f='${Status}' "$1" 2>/dev/null | grep -q 'install ok installed'
    elif command -v rpm >/dev/null 2>&1; then
        rpm -q "$1" >/dev/null 2>&1
    elif command -v pkg >/dev/null 2>&1; then
        pkg info "$1" >/dev/null 2>&1
    else
        return 2
    fi
}
for p in "$@"; do
    installed "$p"; r=$?
    if [ "$r" = 2 ]; then echo "no package manager found to check $p"; bad=1
    elif [ "$want" = present ] && [ "$r" != 0 ]; then echo "$p is not installed"; bad=1
    elif [ "$want" = absent ] && [ "$r" = 0 ]; then echo "$p is installed, should be removed"; bad=1
    fi
done
exit $bad
CIS_HELPER
    cat > "$1/cis_sysctl" <<'CIS_HELPER'
#!/bin/sh
# cis_sysctl KEY VALUE  pass when the running kernel has that value
have=$(sysctl -n "$1" 2>/dev/null | tr -s '[:blank:]' ' ')
want=$(printf '%s' "$2" | tr -s '[:blank:]' ' ')
[ "$have" = "$want" ] || { echo "$1 is ${have:-not set}, should be $2"; exit 1; }
CIS_HELPER
    cat > "$1/cis_defaults" <<'CIS_HELPER'
#!/bin/sh
# cis_defaults DOMAIN KEY TYPE VALUE  pass when macOS defaults has that value
have=$(defaults read "$1" "$2" 2>/dev/null) || { echo "$1 $2 is not set"; exit 1; }
want=$4
case "$3" in -bool|-boolean) case "$want" in true|TRUE|True|yes|YES|1) want=1 ;; *) want=0 ;; esac ;; esac
[ "$have" = "$want" ] || { echo "$1 $2 is $have, should be $want"; exit 1; }
CIS_HELPER
    chmod 755 "$1"/cis_*
}

# ---------------------------------------------------------------------------
# Backup before --apply, and --undo
backup_roots() {
    if [ -n "$ROOTS" ]; then printf '%s' "$ROOTS"; return; fi
    case "$(uname -s)" in
        Darwin) printf '%s' "private/etc Library/Preferences$EXTRA_ROOTS" ;;
        *) printf '%s' "etc$EXTRA_ROOTS" ;;
    esac
}

# snapshot FILE: one line for each file, folder and link in the backup folders:
# path, a tab, then type and mode, owner, group and size; files get a second line with their checksum
snapshot() {
    ( cd / || exit 1
      LC_ALL=C; export LC_ALL
      for r in $(backup_roots); do
          [ -e "$r" ] || continue
          find "$r" \( -type f -o -type d -o -type l \) -exec ls -ldn {} + 2>/dev/null | awk '{
              meta = substr($1, 1, 10) " " $3 " " $4
              if (substr($1, 1, 1) != "d") meta = meta " " $5
              for (i = 1; i <= 8; i++) $i = ""
              sub(/^ +/, ""); print $0 "\t" meta }'
          find "$r" -type f -exec cksum {} + 2>/dev/null | awk '{ c = $1; $1 = ""; $2 = ""; sub(/^ +/, ""); print $0 "\tsum " c }'
      done ) | LC_ALL=C sort > "$1"
}

start_backup() {
    BACKUP_DIR="$PWD/$NAME-backup-$STAMP"
    (umask 077; mkdir "$BACKUP_DIR") || exit 1
    echo "Saving a copy of /$(backup_roots | sed 's/ / \//g') in $BACKUP_DIR (skip this with --no-backup)"
    backup_roots > "$BACKUP_DIR/roots.txt"
    snapshot "$BACKUP_DIR/before.txt"
    # shellcheck disable=SC2046  # the folder list is meant to be split into words
    ( cd / && tar -cpf "$BACKUP_DIR/files.tar" $(backup_roots) ) 2> "$BACKUP_DIR/tar-messages.txt"
    if [ ! -s "$BACKUP_DIR/files.tar" ] || [ ! -s "$BACKUP_DIR/before.txt" ]; then
        echo "The backup could not be made, so nothing was changed. See $BACKUP_DIR/tar-messages.txt"
        exit 1
    fi
}

# write_changes DIR LIST: compare the folders with the snapshot in DIR and write LIST, which --undo works from
write_changes() {
    snapshot "$1/after.txt"
    LC_ALL=C comm -3 "$1/before.txt" "$1/after.txt" | sed 's/^	//' |
        awk -F '\t' '{ p = $1; if ($2 ~ /^l/) sub(/ -> .*$/, "", p); print p }' | LC_ALL=C sort -u > "$1/changed.txt"
    awk -F '\t' '
        function octal(m,   i, o, s) {
            o = ""
            for (i = 0; i < 3; i++) {
                s = 0
                if (substr(m, 2 + i * 3, 1) == "r") s += 4
                if (substr(m, 3 + i * 3, 1) == "w") s += 2
                if (substr(m, 4 + i * 3, 1) ~ /[xst]/) s += 1
                o = o s
            }
            s = 0
            if (substr(m, 4, 1) ~ /[sS]/) s += 4
            if (substr(m, 7, 1) ~ /[sS]/) s += 2
            if (substr(m, 10, 1) ~ /[tT]/) s += 1
            return s o
        }
        FNR == NR {
            if ($2 !~ /^sum /) {
                p = $1
                if ($2 ~ /^l/) { t = p; sub(/ -> .*$/, "", p); sub(/^.* -> /, "", t); target[p] = t }
                meta[p] = $2
            }
            next
        }
        {
            p = $0
            if (!(p in meta)) { print "remove\t" p; next }
            split(meta[p], f, " ")
            if (substr(f[1], 1, 1) == "d") print "dir\t" p "\t" f[2] ":" f[3] "\t" octal(f[1])
            else if (substr(f[1], 1, 1) == "l") print "link\t" p "\t" target[p]
            else print "restore\t" p
        }' "$1/before.txt" "$1/changed.txt" > "$2.part" && mv "$2.part" "$2"
    rm -f "$1/changed.txt"
}

finish_backup() {
    [ -n "$BACKUP_DIR" ] || return 0
    write_changes "$BACKUP_DIR" "$BACKUP_DIR/changes.txt"
    if [ ! -s "$BACKUP_DIR/changes.txt" ]; then
        rm -rf "$BACKUP_DIR"; BACKUP_DIR=""
        echo "No file in the backed-up folders changed, so the backup was removed."
        return 0
    fi
    [ -n "$LOG" ] && cp "$LOG" "$BACKUP_DIR/" 2>/dev/null
    echo "$(wc -l < "$BACKUP_DIR/changes.txt" | tr -d ' ') files changed. Backup: $BACKUP_DIR"
}

# A lost connection, Ctrl+C or kill: write the list for --undo before leaving
stopped() {
    trap '' HUP INT TERM PIPE
    echo; echo "Stopped before the end."
    # Without files.tar the backup was not complete yet, and no setting had run
    if [ -n "$BACKUP_DIR" ] && [ ! -f "$BACKUP_DIR/files.tar" ]; then rm -rf "$BACKUP_DIR"; BACKUP_DIR=""; fi
    finish_backup
    [ -z "$BACKUP_DIR" ] || echo "To undo what it changed: sudo $0 --undo $BACKUP_DIR --apply"
    exit 130
}

run_undo() {
    local list kind p owner mode failed n_restore n_remove n_dir
    list="$UNDO/changes.txt"
    if [ -d "$UNDO" ] && [ ! -r "$UNDO" ] && [ "$(id -u)" != 0 ]; then
        echo "Only root can read this backup. Run this with sudo."
        exit 1
    fi
    if [ ! -s "$UNDO/before.txt" ] || [ ! -f "$UNDO/files.tar" ]; then
        echo "$UNDO is not a backup made by --apply (before.txt or files.tar is missing)."
        exit 2
    fi
    if [ ! -f "$list" ]; then
        # The run was cut off (a restart, a crash), so there is no list: find what is different now
        list="$UNDO/changes-now.txt"
        [ ! -f "$UNDO/roots.txt" ] || ROOTS=$(cat "$UNDO/roots.txt")
        write_changes "$UNDO" "$list"
        echo "That run did not finish. This list holds everything that changed since it started, also changes made by others:"
    fi
    n_restore=$(grep -c -e '^restore	' -e '^link	' "$list"); n_remove=$(grep -c '^remove	' "$list"); n_dir=$(grep -c '^dir	' "$list")
    echo "This backup puts back $n_restore files, removes $n_remove new files and resets $n_dir folders:"
    sed -e 's/^restore	/  put back  \//' -e 's/^link	\([^	]*\)	\(.*\)/  put back  \/\1 -> \2/' -e 's/^remove	/  remove    \//' -e 's/^dir	\([^	]*\)	.*/  reset     \/\1/' "$list"
    if [ "$APPLY" = 0 ]; then
        echo "Nothing was changed. Run again with --apply to undo."
        return 0
    fi
    [ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
    failed=0
    # Files are first taken out of the backup into a staging folder; a file is replaced only when its copy is there
    stage="$UNDO/staging-$STAMP"
    (umask 077; mkdir "$stage") || exit 1
    while IFS='	' read -r kind p owner mode; do
        # Only plain paths under the backed-up folders: never empty, absolute or with ..
        case "$p" in ""|/*|*..*|.*) echo "[skipped] unexpected path in changes.txt: $p"; failed=$((failed + 1)); continue ;; esac
        case "$kind" in
            restore)
                if ! ( cd "$stage" && tar -xpf "$UNDO/files.tar" "$p" ) 2>/dev/null || { [ ! -e "$stage/$p" ] && [ ! -L "$stage/$p" ]; }; then
                    echo "[failed] /$p is not in the backup, left as it is"; failed=$((failed + 1)); continue
                fi
                { { [ ! -d "/$p" ] || [ -L "/$p" ] || rm -rf "/${p:?}"; } && { [ ! -L "/$p" ] || rm -f "/$p"; } &&
                    mkdir -p "$(dirname "/$p")" && cp -p "$stage/$p" "/$p"; } ||
                    { echo "[failed] could not put back /$p"; failed=$((failed + 1)); } ;;
            link)
                # owner holds the link target here
                { rm -rf "/${p:?}" && mkdir -p "$(dirname "/$p")" && ln -s "$owner" "/$p"; } ||
                    { echo "[failed] could not put back the link /$p"; failed=$((failed + 1)); } ;;
            dir)
                [ -d "/$p" ] || mkdir -p "/$p"
                { chown "$owner" "/$p" && chmod "$mode" "/$p"; } || { echo "[failed] could not reset /$p"; failed=$((failed + 1)); } ;;
        esac
    done < "$list"
    # New files and folders: deepest first, and a folder only when it is empty
    grep '^remove	' "$list" | cut -f2 | LC_ALL=C sort -r | while IFS= read -r p; do
        case "$p" in ""|/*|*..*|.*) continue ;; esac
        if [ -d "/$p" ] && [ ! -L "/$p" ]; then rmdir "/$p" 2>/dev/null || echo "[kept] /$p is not empty"; else rm -f "/$p"; fi
    done
    rm -rf "$stage"
    echo "Undo finished with $failed failed."
    echo "Packages, services, kernel settings, mounts and anything outside the backed-up folders were not undone."
    echo "Restart the computer, or reload what changed (for example: systemctl daemon-reload; sysctl --system)."
    [ "$failed" = 0 ]
}

# ---------------------------------------------------------------------------
if [ -n "$UNDO" ]; then
    run_undo
    exit $?
fi

LOG=""; BACKUP_DIR=""; NEXT_CHECK=""
if [ "$APPLY" = 1 ] || [ "$CHECK" = 1 ]; then
    if [ "$APPLY" = 1 ]; then
        [ "$NEED_ROOT" = 0 ] || [ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
    fi
    check_system
    WORK="${TMPDIR:-/tmp}/cis-$$-$RANDOM$RANDOM"
    (umask 077; mkdir "$WORK" && mkdir "$WORK/empty") || exit 1
    trap 'rm -rf "$WORK"' EXIT
    trap 'stopped' HUP INT TERM
    TMP="$WORK/commands"
    write_helpers "$WORK/bin"
    PATH="$WORK/bin:$PATH"; export PATH
    if [ "$CHECK" = 1 ]; then
        LOG="$PWD/$NAME-check-$STAMP.csv"
        echo 'number,state,result,title,detail' > "$LOG" || exit 1
    else
        LOG="$PWD/$NAME-$STAMP.log"
        # Package managers must not stop to ask a question
        export DEBIAN_FRONTEND=noninteractive
        apt() { command apt-get -y "$@"; }; apt-get() { command apt-get -y "$@"; }
        dnf() { command dnf -y "$@"; }; yum() { command yum -y "$@"; }
        zypper() { command zypper --non-interactive "$@"; }
        export -f apt apt-get dnf yum zypper
        if [ "$BACKUP" = 1 ]; then
            if [ "$NEED_ROOT" = 0 ]; then
                echo "These settings are not kept in local files, so no backup is made and --undo cannot put them back."
            else
                start_backup
            fi
        fi
    fi
fi
done_count=0; failed=0; review=0; other=0; ready=0; passed=0; manual=0

TOTAL=282; seen=0; LIVE=0; CLEAR=""; COLS=80
if { [ "$APPLY" = 1 ] || [ "$CHECK" = 1 ]; } && [ -t 1 ]; then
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
csv() { printf '"%s"' "$(printf '%s' "$1" | sed 's/"/""/g' | tr '\n' ' ')"; }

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

# check_for, with the check commands on standard input: they belong to the next setting
check_for() { NEXT_CHECK=$(cat); }

# run_check COMMANDS: every line must pass, and every failure is reported in $WORK/output
run_check() {
    { echo 'r=0'; printf '%s\n' "$1" | sed 's/$/ || r=1/'; echo 'exit $r'; } > "$TMP"
    (cd "$WORK/empty" && sh "$TMP") < /dev/null > "$WORK/output" 2>&1
}

# setting ID ROLE STATE TITLE REASON, with the commands on standard input
setting() {
    local id="$1" role="$2" state="$3" title="$4" reason="$5" code check chosen=0 result detail
    code=$(cat); check=$NEXT_CHECK; NEXT_CHECK=""
    progress "$id $title"
    seen=$((seen + 1))
    case "$SKIP" in *" $id "*) return ;; esac
    if [ "$ONLY" != " " ]; then
        case "$ONLY" in *" $id "*) chosen=1 ;; *) return ;; esac
    fi
    # A setting named with --only runs whatever its profile
    if [ "$role" != all ] && [ "$role" != "$PROFILE" ] && [ "$chosen" = 0 ]; then
        other=$((other + 1))
        [ "$PROFILE" ] || [ "$CHECK" = 1 ] || say "[$role only] $id $title (choose with --profile)"
        return
    fi
    if [ "$CHECK" = 1 ]; then
        if [ -z "$check" ]; then
            manual=$((manual + 1)); result=manual; detail="check by hand: see Audit in the JSON or spreadsheet"
            say "[manual] $id $title"
        else
            if run_check "$check"; then
                passed=$((passed + 1)); result=pass; detail=""
                say "[pass] $id $title"
            else
                failed=$((failed + 1)); result=fail; detail=$(grep . "$WORK/output" | head -n 3 | cut -c1-200)
                say "[fail] $id $title - $(printf '%s' "$detail" | head -n 1)"
            fi
        fi
        { printf '%s,%s,%s,' "$id" "$state" "$result"; csv "$title"; printf ','; csv "$detail"; printf '\n'; } >> "$LOG"
        return
    fi
    if [ "$APPLY" = 0 ]; then
        if [ "$state" = ready ]; then ready=$((ready + 1)); else review=$((review + 1)); fi
        say "[$state] $id $title${reason:+ - $reason}"
        if [ "$SHOW" = 1 ]; then
            printf '%s\n' "$code" | sed 's/^/      /'
            [ -z "$check" ] || { echo "    check:"; printf '%s\n' "$check" | sed 's/^/      /'; }
        fi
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
        cat "$WORK/output" >> "$LOG"
        # The commands can end well without the setting taking effect, so check it
        if [ -z "$check" ] || run_check "$check"; then
            done_count=$((done_count + 1)); say "[done] $id $title"
            return
        fi
        failed=$((failed + 1)); say "[failed] $id $title - the commands ran, but the check still fails: $(grep . "$WORK/output" | head -n 1 | cut -c1-150)"
        echo "The commands ran, but the check still fails:" >> "$LOG"
    else
        failed=$((failed + 1)); say "[failed] $id $title - $(grep . "$WORK/output" | tail -n 1 | cut -c1-150)"
    fi
    cat "$WORK/output" >> "$LOG"
}

setting 1.2 all review 'ALMA-09-001120 AlmaLinux OS 9 must automatically lock graphical user sessions after 15 minutes of inactivity.' 'the benchmark does not say that it can be automated; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

[org/gnome/desktop/session]
# Set the lock time out to 600 seconds before the session is considered idle idle-delay=uint32 600

dconf update
:
CIS_COMMANDS

setting 1.3 all review 'ALMA-09-001230 AlmaLinux OS 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.4 all review 'ALMA-09-001340 AlmaLinux OS 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.5 all review 'ALMA-09-001450 AlmaLinux OS 9 must initiate a session lock for graphical user interfaces when the screensaver is activated.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.6 all review 'ALMA-09-001560 AlmaLinux OS 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.8 all review 'ALMA-09-002000 AlmaLinux OS 9 must be able to directly initiate a session lock for all connection types using smart card when the smart card is removed.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect select sssd with-smartcard with-smartcard-lock-on-removal

dconf update
:
CIS_COMMANDS

setting 1.9 all review 'ALMA-09-002110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user smart card removal action.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.10 all review 'ALMA-09-002770 AlmaLinux OS 9 must log SSH connection attempts and failures to the server.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "LogLevel VERBOSE" > /etc/ssh/sshd_config.d/40-loglevel.conf
:
CIS_COMMANDS

setting 1.16 all review 'ALMA-09-003430 AlmaLinux OS 9 must implement DOD-approved systemwide cryptographic policies to protect the confidentiality of SSH server connections.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall openssh-server
:
CIS_COMMANDS

setting 1.18 all review 'ALMA-09-003650 AlmaLinux OS 9 must force a frequent session key renegotiation for SSH connections to the server.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "RekeyLimit 1G 1h" > /etc/ssh/sshd_config.d/40-rekeylimit.conf
:
CIS_COMMANDS

setting 1.24 all review 'ALMA-09-004750 AlmaLinux OS 9 must automatically expire temporary accounts within 72 hours.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E $(date -d +3days +%Y-%m-%d) <account_name>
:
CIS_COMMANDS

setting 1.25 all review 'ALMA-09-004970 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.26 all review 'ALMA-09-005080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.27 all review 'ALMA-09-005190 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.28 all review 'ALMA-09-005300 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.29 all review 'ALMA-09-005410 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.30 all review 'ALMA-09-005960 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.31 all review 'ALMA-09-006070 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect the files within /etc/sudoers.d/' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.33 all review 'ALMA-09-006290 AlmaLinux OS 9 must require a boot loader password.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-setpassword
:
CIS_COMMANDS

setting 1.34 all review 'ALMA-09-006400 AlmaLinux OS 9 must require a unique superuser'\''s name upon booting into single-user and maintenance modes.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/root/superman/' /etc/grub.d/01_users
grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked debug-shell.service
cis_svc stopped debug-shell.service
CIS_CHECK
setting 1.37 all review 'ALMA-09-006950 The AlmaLinux OS 9 debug-shell systemd service must be disabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl mask --now debug-shell.service
:
CIS_COMMANDS

setting 1.38 all review 'ALMA-09-007060 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control on hardlinks.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "fs.protected_hardlinks = 1" > /etc/sysctl.d/60-hardlinks.conf

sysctl -system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 1.40 all review 'ALMA-09-006840 AlmaLinux OS 9 must have the sudo package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y sudo
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present postfix
CIS_CHECK
setting 1.41 all review 'ALMA-09-006845 AlmaLinux OS 9 must have the postfix package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf install -y postfix
:
CIS_COMMANDS

setting 1.42 all review 'ALMA-09-007170 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "fs.protected_symlinks = 1" > /etc/sysctl.d/60-symlinks.conf

sysctl --system
:
CIS_COMMANDS

setting 1.43 all review 'ALMA-09-007280 AlmaLinux OS 9 must audit uses of the "execve" system call.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.44 all review 'ALMA-09-007500 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.45 all review 'ALMA-09-007610 AlmaLinux OS 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.46 all review 'ALMA-09-007720 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.50 all review 'ALMA-09-008160 AlmaLinux OS 9 must maintain an account lock until the locked account is manually released by an administrator; and not automatically after a set time.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.52 all review 'ALMA-09-008380 AlmaLinux OS 9 must configure the appropriate SELinux context on the nondefault faillock tally directory.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
mkdir /var/log/faillock

semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

restorecon -RFv /var/log/faillock
:
CIS_COMMANDS

setting 1.53 all review 'ALMA-09-008490 AlmaLinux OS 9 must prevent users from disabling the Standard Mandatory DOD Notice and Consent Banner for graphical user interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "banner-message-enable" | tee /etc/dconf/db/local.d/locks/00-banner > /dev/null
dconf update
:
CIS_COMMANDS

setting 1.54 all review 'ALMA-09-008600 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/01-banner-message

dconf update
:
CIS_COMMANDS

setting 1.55 all review 'ALMA-09-008710 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user logon.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/issue
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present s-nail
CIS_CHECK
setting 1.57 all review 'ALMA-09-009260 AlmaLinux OS 9 must have the s-nail package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y s-nail
:
CIS_COMMANDS

setting 1.58 all review 'ALMA-09-009370 AlmaLinux OS 9 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.59 all review 'ALMA-09-009480 AlmaLinux OS 9 SSH daemon must not allow Kerberos authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.65 all review 'ALMA-09-010140 AlmaLinux OS 9 must prevent the loading of a new kernel for later execution.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.66 all review 'ALMA-09-010250 AlmaLinux OS 9 system commands must be group-owned by root or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [FILE]
:
CIS_COMMANDS

setting 1.67 all review 'ALMA-09-010360 AlmaLinux OS 9 system commands must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [FILE]
:
CIS_COMMANDS

setting 1.68 all review 'ALMA-09-010470 AlmaLinux OS 9 system commands must have mode 755 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 [FILE]
:
CIS_COMMANDS

setting 1.69 all review 'ALMA-09-010580 AlmaLinux OS 9 library directories must be group-owned by root or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [DIRECTORY]
:
CIS_COMMANDS

setting 1.70 all review 'ALMA-09-010690 AlmaLinux OS 9 library directories must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [DIRECTORY]
:
CIS_COMMANDS

setting 1.71 all review 'ALMA-09-010800 AlmaLinux OS 9 library directories must have mode 755 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.72 all review 'ALMA-09-010910 AlmaLinux OS 9 library files must be group-owned by root or a system account.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -group root -exec chown :root {} +
:
CIS_COMMANDS

setting 1.73 all review 'ALMA-09-011020 AlmaLinux OS 9 library files must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 1.74 all review 'ALMA-09-011130 AlmaLinux OS 9 library files must have mode 755 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' -perm /022 -exec chmod go-w {} +
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked systemd-coredump.socket
cis_svc stopped systemd-coredump.socket
CIS_CHECK
setting 1.76 all review 'ALMA-09-011350 AlmaLinux OS 9 must disable acquiring, saving, and processing core dumps.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl mask --now systemd-coredump.socket

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.79 all review 'ALMA-09-011680 AlmaLinux OS 9 must disable the kernel.core_pattern.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.80 all review 'ALMA-09-011790 AlmaLinux OS 9 cron configuration files directory must be group-owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [cron config file]
:
CIS_COMMANDS

setting 1.81 all review 'ALMA-09-011900 AlmaLinux OS 9 cron configuration files directory must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [cron config file]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0600 /etc/crontab
CIS_CHECK
setting 1.83 all review 'ALMA-09-012120 AlmaLinux OS 9 /etc/crontab file must have mode 0600.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0600 /etc/crontab
:
CIS_COMMANDS

setting 1.84 all review 'ALMA-09-012230 AlmaLinux OS 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.85 all review 'ALMA-09-012340 AlmaLinux OS 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.86 all review 'ALMA-09-012450 All AlmaLinux OS 9 local files and directories must have a valid group owner.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp <group> <file>
:
CIS_COMMANDS

setting 1.87 all review 'ALMA-09-012560 All AlmaLinux OS 9 local files and directories must have a valid owner.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown <user> <file>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/group-
CIS_CHECK
setting 1.88 all review 'ALMA-09-012670 AlmaLinux OS 9 /etc/group- file must be group owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/group-
CIS_CHECK
setting 1.89 all review 'ALMA-09-012780 AlmaLinux OS 9 /etc/group- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/group-
CIS_CHECK
setting 1.90 all review 'ALMA-09-012890 AlmaLinux OS 9 /etc/group- file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/group
CIS_CHECK
setting 1.91 all review 'ALMA-09-013000 AlmaLinux OS 9 /etc/group file must be group owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/group
CIS_CHECK
setting 1.92 all review 'ALMA-09-013110 AlmaLinux OS 9 /etc/group file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/group
CIS_CHECK
setting 1.93 all review 'ALMA-09-013220 AlmaLinux OS 9 /etc/group file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /boot/grub2/grub.cfg
CIS_CHECK
setting 1.94 all review 'ALMA-09-013330 The /boot/grub2/grub.cfg file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /boot/grub2/grub.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /boot/grub2/grub.cfg
CIS_CHECK
setting 1.95 all review 'ALMA-09-013440 The /boot/grub2/grub.cfg file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.96 all review 'ALMA-09-013550 AlmaLinux OS 9 must disable the ability of systemd to spawn an interactive boot process.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/gshadow-
CIS_CHECK
setting 1.97 all review 'ALMA-09-013660 AlmaLinux OS 9 /etc/gshadow- file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/gshadow-
CIS_CHECK
setting 1.98 all review 'ALMA-09-013770 AlmaLinux OS 9 /etc/gshadow- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/gshadow-
CIS_CHECK
setting 1.99 all review 'ALMA-09-013880 AlmaLinux OS 9 /etc/gshadow- file must have mode 0000 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/gshadow
CIS_CHECK
setting 1.100 all review 'ALMA-09-013990 AlmaLinux OS 9 /etc/gshadow file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/gshadow
CIS_CHECK
setting 1.101 all review 'ALMA-09-014100 AlmaLinux OS 9 /etc/gshadow file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/gshadow
CIS_CHECK
setting 1.102 all review 'ALMA-09-014210 AlmaLinux OS 9 /etc/gshadow file must have mode 0000 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/gshadow
:
CIS_COMMANDS

setting 1.103 all review 'ALMA-09-014320 The graphical display manager must not be the default target on AlmaLinux OS 9 unless approved.' 'the benchmark does not say that it can be automated; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
systemctl set-default multi-user.target
:
CIS_COMMANDS

setting 1.104 all review 'ALMA-09-014430 AlmaLinux OS 9 must disable the user list at logon for graphical user interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/02-login-screen

dconf update
:
CIS_COMMANDS

setting 1.106 all review 'ALMA-09-014650 All AlmaLinux OS 9 local interactive user home directories defined in the /etc/passwd file must exist.' 'the benchmark does not say that it can be automated; it uses an example user name' <<'CIS_COMMANDS'
set -e
mkdir /home/testdupe
chown testdupe /home/testdupe
chgrp testdupe /home/testdupe
chmod 0700 /home/testdupe
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' test /home/test
CIS_CHECK
setting 1.107 all review 'ALMA-09-014760 All AlmaLinux OS 9 local interactive user home directories must be group-owned by the home directory owner'\''s primary group.' 'the benchmark does not say that it can be automated; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp test /home/test
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /home/test
CIS_CHECK
setting 1.112 all review 'ALMA-09-015310 All AlmaLinux OS 9 local interactive user home directories must have mode 0750 or less permissive.' 'the benchmark does not say that it can be automated; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/test
:
CIS_COMMANDS

setting 1.116 all review 'ALMA-09-015860 AlmaLinux OS 9 must not have accounts configured with blank or null passwords.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd [username]

passwd -l [username]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/passwd-
CIS_CHECK
setting 1.117 all review 'ALMA-09-015970 AlmaLinux OS 9 /etc/passwd- file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/passwd-
CIS_CHECK
setting 1.118 all review 'ALMA-09-016080 AlmaLinux OS 9 /etc/passwd- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/passwd-
CIS_CHECK
setting 1.119 all review 'ALMA-09-016190 AlmaLinux OS 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/passwd
CIS_CHECK
setting 1.120 all review 'ALMA-09-016300 AlmaLinux OS 9 /etc/passwd file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/passwd
CIS_CHECK
setting 1.121 all review 'ALMA-09-016410 AlmaLinux OS 9 /etc/passwd file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/passwd
CIS_CHECK
setting 1.122 all review 'ALMA-09-016520 AlmaLinux OS 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/shadow-
CIS_CHECK
setting 1.123 all review 'ALMA-09-016630 AlmaLinux OS 9 /etc/shadow- file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/shadow-
CIS_CHECK
setting 1.124 all review 'ALMA-09-016740 AlmaLinux OS 9 /etc/shadow- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/shadow-
CIS_CHECK
setting 1.125 all review 'ALMA-09-016850 AlmaLinux OS 9 /etc/shadow- file must have mode 0000 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/shadow
CIS_CHECK
setting 1.126 all review 'ALMA-09-016960 AlmaLinux OS 9 /etc/shadow file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/shadow
CIS_CHECK
setting 1.127 all review 'ALMA-09-017070 AlmaLinux OS 9 /etc/shadow file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/shadow
CIS_CHECK
setting 1.128 all review 'ALMA-09-017180 AlmaLinux OS 9 /etc/shadow file must have mode 0000 to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/shadow
:
CIS_COMMANDS

setting 1.135 all review 'ALMA-09-017950 AlmaLinux OS 9 must not have unauthorized accounts.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
userdel  -rf <unauthorized_user>
:
CIS_COMMANDS

setting 1.140 all review 'ALMA-09-018500 AlmaLinux OS 9 must not accept router advertisements on all IPv6 interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.141 all review 'ALMA-09-018610 AlmaLinux OS 9 must ignore Internet Control Message Protocol (ICMP) redirect messages.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 1.142 all review 'ALMA-09-018720 The firewalld service on AlmaLinux OS 9 must be active.' 'the benchmark does not say that it can be automated; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl enable --now firewalld
:
CIS_COMMANDS

setting 1.143 all review 'ALMA-09-018830 AlmaLinux OS 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --add-service=ssh --zone=drop

firewall-cmd --set-default-zone=drop

firewall-cmd --permanent --zone=drop --change-interface=enp1s0

firewall-cmd --reload

firewall-cmd --get-active-zones

firewall-cmd --permanent --info-zone=drop | grep target

firewall-cmd --permanent --new-zone=stig
firewall-cmd --reload
firewall-cmd --permanent --change-interface=enp1s0 --zone=stig
firewall-cmd --permanent --add-service=ssh --zone=stig
firewall-cmd --permanent --set-target=DROP --zone=stig
firewall-cmd --set-default-zone=stig
:
CIS_COMMANDS

setting 1.144 all review 'ALMA-09-018940 AlmaLinux OS 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.145 all review 'ALMA-09-019050 AlmaLinux OS 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.146 all review 'ALMA-09-019160 AlmaLinux OS 9 must not enable IP packet forwarding unless the system is a router.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.148 all review 'ALMA-09-019380 AlmaLinux OS 9 must log packets with impossible addresses.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.149 all review 'ALMA-09-019490 AlmaLinux OS 9 must be configured to prevent unrestricted mail relaying.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nss-tools
CIS_CHECK
setting 1.150 all review 'ALMA-09-019600 AlmaLinux OS 9 must have the nss-tools package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y nss-tools
:
CIS_COMMANDS

setting 1.151 all review 'ALMA-09-019710 AlmaLinux OS 9 network interfaces must not be in promiscuous mode.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 1.152 all review 'ALMA-09-019820 AlmaLinux OS 9 must use reverse path filtering on all IP interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.153 all review 'ALMA-09-019930 AlmaLinux OS 9 must not send Internet Control Message Protocol (ICMP) redirects.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.154 all review 'ALMA-09-020040 There must be no .shosts files on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/.shosts
:
CIS_COMMANDS

setting 1.155 all review 'ALMA-09-020150 There must be no shosts.equiv files on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/shosts.equiv
:
CIS_COMMANDS

setting 1.156 all review 'ALMA-09-020260 Alma Linux OS 9 must not accept IPv4 source-routed packets by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.157 all review 'ALMA-09-020370 AlmaLinux OS 9 SSH daemon must not allow compression or must only allow compression after successful authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'Compression no' > /etc/ssh/sshd_config.d/40-compression.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.158 all review 'ALMA-09-020480 The AlmaLinux OS 9 SSH server configuration file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
:
CIS_COMMANDS

setting 1.159 all review 'ALMA-09-020590 The AlmaLinux OS 9 SSH server configuration file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
:
CIS_COMMANDS

setting 1.160 all review 'ALMA-09-020700 AlmaLinux OS 9 SSH server configuration files must have mode 0600 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0600 /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
:
CIS_COMMANDS

setting 1.161 all review 'ALMA-09-020810 AlmaLinux OS 9 must not allow a noncertificate trusted host SSH logon to the system.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'HostbasedAuthentication no' > /etc/ssh/sshd_config.d/40-hostbasedauthentication.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.162 all review 'ALMA-09-020920 AlmaLinux OS 9 SSH private host key files must have mode 0640 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /etc/ssh/ssh_host*key

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.163 all review 'ALMA-09-021030 AlmaLinux OS 9 SSH public host key files must have mode 0644 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/ssh/*key.pub

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.164 all review 'ALMA-09-021140 AlmaLinux OS 9 SSH daemon must not allow known hosts authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'IgnoreUserKnownHosts yes' > /etc/ssh/sshd_config.d/40-knownhosts.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.165 all review 'ALMA-09-021250 AlmaLinux OS 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'PrintLastLog yes' > /etc/ssh/sshd_config.d/40-lastlog.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.166 all review 'ALMA-09-021360 AlmaLinux OS 9 SSH daemon must not allow rhosts authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'IgnoreRhosts yes' > /etc/ssh/sshd_config.d/40-rhosts.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.167 all review 'ALMA-09-021470 AlmaLinux OS 9 SSH daemon must disable remote X connections for interactive users.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'X11forwarding no' > /etc/ssh/sshd_config.d/40-x11forwarding.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.168 all review 'ALMA-09-021580 AlmaLinux OS 9 SSH daemon must prevent remote hosts from connecting to the proxy display.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'X11UseLocalhost yes' > /etc/ssh/sshd_config.d/40-x11local.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.169 all review 'ALMA-09-021690 If the Trivial File Transfer Protocol (TFTP) server is required, the TFTP daemon must be configured to operate in secure mode.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl edit tftp.service
:
CIS_COMMANDS

setting 1.170 all review 'ALMA-09-021800 AlmaLinux OS 9 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time (JIT) compiler.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.171 all review 'ALMA-09-021910 AlmaLinux OS 9 effective dconf policy must match the policy keyfiles.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.172 all review 'ALMA-09-022020 AlmaLinux OS 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
restorecon -v <device_path>

dnf reinstall <package_name>
:
CIS_COMMANDS

setting 1.173 all review 'ALMA-09-022130 All AlmaLinux OS 9 local initialization files must have mode 0740 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0740 /home/testuser/.<INIT_FILE>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present gnutls-utils
CIS_CHECK
setting 1.174 all review 'ALMA-09-022240 AlmaLinux OS 9 must have the gnutls-utils package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y gnutls-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked kdump
cis_svc stopped kdump
CIS_CHECK
setting 1.175 all review 'ALMA-09-022350 The kdump service on AlmaLinux OS 9 must be disabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl mask --now kdump
:
CIS_COMMANDS

setting 1.176 all review 'ALMA-09-022460 AlmaLinux OS 9 must disable the ability of a user to restart the system from the login screen.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.177 all review 'ALMA-09-022570 AlmaLinux OS 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.181 all review 'ALMA-09-023010 AlmaLinux OS 9 must disable the use of user namespaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.185 all review 'ALMA-09-023560 AlmaLinux OS 9 must configure a DNS processing mode set be Network Manager.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload NetworkManager
:
CIS_COMMANDS

setting 1.186 all review 'ALMA-09-023670 AlmaLinux OS 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
nmcli connection modify [connection name] ipv4.dns [name server 1]
nmcli connection modify [connection name] ipv4.dns [name server 2]
:
CIS_COMMANDS

setting 1.189 all review 'ALMA-09-024000 AlmaLinux OS 9 must be configured so that the cryptographic hashes of system files match vendor values.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'

dnf whatprovides /usr/bin/tar

dnf reinstall tar
rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
:
CIS_COMMANDS

setting 1.190 all review 'ALMA-09-024110 AlmaLinux OS 9 must clear the page allocator to prevent use-after-free attacks.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.191 all review 'ALMA-09-024330 AlmaLinux OS 9 security patches and updates must be installed and up to date.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf upgrade
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils-python-utils
CIS_CHECK
setting 1.192 all review 'ALMA-09-024440 AlmaLinux OS 9 policycoreutils-python-utils package must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y policycoreutils-python-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rng-tools
cis_svc enabled rngd
cis_svc running rngd
CIS_CHECK
setting 1.193 all review 'ALMA-09-024550 AlmaLinux OS 9 must enable the hardware random number generator entropy gatherer service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y rng-tools

systemctl enable --now rngd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rng-tools
CIS_CHECK
setting 1.194 all review 'ALMA-09-024660 AlmaLinux OS 9 must have the rng-tools package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y rng-tools
:
CIS_COMMANDS

setting 1.195 all review 'ALMA-09-024770 The SSH daemon must perform strict mode checking of home directory configuration files.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "StrictModes yes" > /etc/ssh/sshd_config.d/strictmodes.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.196 all review 'ALMA-09-024990 AlmaLinux OS 9 system accounts must not have an interactive login shell.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod --shell /sbin/nologin <user>
:
CIS_COMMANDS

setting 1.201 all review 'ALMA-09-025650 AlmaLinux OS 9 must disable virtual system calls.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.202 all review 'ALMA-09-025760 AlmaLinux OS 9 must use cron logging.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.203 all review 'ALMA-09-025870 AlmaLinux OS 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled fapolicyd
cis_svc running fapolicyd
CIS_CHECK
setting 1.225 all review 'ALMA-09-028290 AlmaLinux OS 9 fapolicy module must be enabled.' 'the benchmark does not say that it can be automated; it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
systemctl enable --now fapolicyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present fapolicyd
CIS_CHECK
setting 1.226 all review 'ALMA-09-028400 AlmaLinux OS 9 fapolicy module must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y fapolicyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent iprutils
CIS_CHECK
setting 1.229 all review 'ALMA-09-028730 AlmaLinux OS 9 must not have the iprutils package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y iprutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent quagga
CIS_CHECK
setting 1.230 all review 'ALMA-09-028840 AlmaLinux OS 9 must not have the quagga package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y quagga
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent sendmail
CIS_CHECK
setting 1.231 all review 'ALMA-09-028950 AlmaLinux OS 9 must not have the sendmail package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y sendmail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tftp
CIS_CHECK
setting 1.232 all review 'ALMA-09-029170 AlmaLinux OS 9 must not have a Trivial File Transfer Protocol (TFTP) client package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y tftp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent cups
CIS_CHECK
setting 1.233 all review 'ALMA-09-029390 AlmaLinux OS 9 must not have the cups package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y cups
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gssproxy
CIS_CHECK
setting 1.234 all review 'ALMA-09-029500 AlmaLinux OS 9 must not have the gssproxy package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y gssproxy
:
CIS_COMMANDS

setting 1.235 all review 'ALMA-09-029610 AlmaLinux OS 9 must disable the Asynchronous Transfer Mode (ATM) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/atm.conf
:
CIS_COMMANDS

setting 1.236 all review 'ALMA-09-029720 AlmaLinux OS 9 must be configured to disable Bluetooth.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee  /etc/modprobe.d/bluetooth.conf
:
CIS_COMMANDS

setting 1.237 all review 'ALMA-09-029830 AlmaLinux OS 9 must disable the Controller Area Network (CAN) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/can.conf
:
CIS_COMMANDS

setting 1.239 all review 'ALMA-09-030050 AlmaLinux OS 9 must disable the Stream Control Transmission Protocol (SCTP) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/sctp.conf
:
CIS_COMMANDS

setting 1.241 all review 'ALMA-09-030270 AlmaLinux OS 9 must disable the Transparent Inter Process Communication (TIPC) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/tipc.conf
:
CIS_COMMANDS

setting 1.243 all review 'ALMA-09-030490 Cameras must be disabled or covered when not in use.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/uvcvideo.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nfs-utils
CIS_CHECK
setting 1.244 all review 'ALMA-09-030600 AlmaLinux OS 9 must not have the nfs-utils package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y nfs-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsh
CIS_CHECK
setting 1.245 all review 'ALMA-09-030710 AlmaLinux OS 9 must not have the rsh package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y rsh
:
CIS_COMMANDS

setting 1.246 all review 'ALMA-09-030820 AlmaLinux OS 9 must not install packages from the Extra Packages for Enterprise Linux (EPEL) repository.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y epel-release

sudo dnf config-manager --set-disabled epel
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tuned
CIS_CHECK
setting 1.247 all review 'ALMA-09-030930 AlmaLinux OS 9 must not have the tuned package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y tuned
:
CIS_COMMANDS

setting 1.248 all review 'ALMA-09-031040 A graphical display manager must not be installed on AlmaLinux OS 9 unless approved.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
systemctl isolate multi-user.target

dnf remove -y "xorg*"
systemctl set-default multi-user.target
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ypserv
CIS_CHECK
setting 1.249 all review 'ALMA-09-031150 AlmaLinux OS 9 must not have the ypserv package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y ypserv
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent avahi
CIS_CHECK
setting 1.250 all review 'ALMA-09-031260 AlmaLinux OS 9 must not have the avahi package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y avahi
:
CIS_COMMANDS

setting 1.251 all review 'ALMA-09-031370 AlmaLinux OS 9 must be configured to disable USB mass storage.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/usb-storage.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld
CIS_CHECK
setting 1.252 all review 'ALMA-09-031700 AlmaLinux OS 9 must have the firewalld package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y firewalld
:
CIS_COMMANDS

setting 1.253 all review 'ALMA-09-031920 AlmaLinux OS 9 must require users to provide authentication for privilege escalation.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.254 all review 'ALMA-09-032030 AlmaLinux OS 9 must require users to provide a password for privilege escalation.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '/NOPASSWD/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.258 all review 'ALMA-09-032910 Groups must have unique Group IDs (GIDs).' 'the benchmark does not say that it can be automated; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupmod -g 1002 mygroup
:
CIS_COMMANDS

setting 1.259 all review 'ALMA-09-033020 Duplicate User IDs (UIDs) must not exist for interactive users.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -u 1002 myuser
:
CIS_COMMANDS

setting 1.261 all review 'ALMA-09-033240 AlmaLinux OS 9 SSHD must accept public key authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/pubkey.conf

systemctl restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc
CIS_CHECK
setting 1.262 all review 'ALMA-09-033350 AlmaLinux OS 9 must have the opensc package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y opensc
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled pcscd.socket
cis_svc running pcscd.socket
cis_svc enabled pcscd.service
cis_svc running pcscd.service
CIS_CHECK
setting 1.263 all review 'ALMA-09-033460 The pcscd socket on AlmaLinux OS 9 must be active.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now pcscd.socket
systemctl enable --now pcscd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pcsc-lite
CIS_CHECK
setting 1.264 all review 'ALMA-09-033570 AlmaLinux OS 9 must have the pcsc-lite package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y pcsc-lite
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssl-pkcs11
CIS_CHECK
setting 1.267 all review 'ALMA-09-034010 AlmaLinux OS 9 must have the openssl-pkcs11 package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y openssl-pkcs11
:
CIS_COMMANDS

setting 1.268 all review 'ALMA-09-034120 AlmaLinux OS 9 SSHD must not allow blank passwords.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/emptypasswords.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.270 all review 'ALMA-09-034780 AlmaLinux OS 9 must not permit direct logons to the root account using remote access via SSH.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "PermitRootLogin no" > /etc/ssh/sshd_config.d/root.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.271 all review 'ALMA-09-034890 AlmaLinux OS 9 must disable the graphical user interface automount function unless required.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.272 all review 'ALMA-09-035000 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface automount function.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.273 all review 'ALMA-09-035110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface autorun function.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present usbguard
CIS_CHECK
setting 1.274 all review 'ALMA-09-035210 AlmaLinux OS 9 must have the USBGuard package installed.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
dnf install -y usbguard
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled usbguard
cis_svc running usbguard
CIS_CHECK
setting 1.275 all review 'ALMA-09-035220 AlmaLinux OS 9 must have the USBGuard package enabled.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
systemctl enable --now usbguard
:
CIS_COMMANDS

setting 1.276 all review 'ALMA-09-035440 AlmaLinux OS 9 must block unauthorized peripherals before establishing a connection.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
usbguard generate-policy --no-hashes | tee /etc/usbguard/rules.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent autofs
CIS_CHECK
setting 1.277 all review 'ALMA-09-035550 AlmaLinux OS 9 must not have the autofs package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y autofs
:
CIS_COMMANDS

setting 1.278 all review 'ALMA-09-035660 AlmaLinux OS 9 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
useradd -D -f 35
:
CIS_COMMANDS

setting 1.298 all review 'ALMA-09-037970 Passwords for existing users must have a 60-day maximum password lifetime restriction in /etc/shadow.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -M 60 [user]
:
CIS_COMMANDS

setting 1.300 all review 'ALMA-09-038190 Passwords for existing users must have a 24-hour minimum password lifetime restriction in /etc/shadow.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -m 1 [user]
:
CIS_COMMANDS

setting 1.303 all review 'ALMA-09-038850 For PKI-based authentication, AlmaLinux OS 9 must enforce authorized access to the corresponding private key.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ssh-keygen -n [passphrase]
:
CIS_COMMANDS

setting 1.304 all review 'ALMA-09-038960 AlmaLinux OS 9 must map the authenticated identity to the user or group account for PKI-based authentication.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libreswan
CIS_CHECK
setting 1.307 all review 'ALMA-09-039510 The libreswan package must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y libreswan
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog-gnutls
CIS_CHECK
setting 1.308 all review 'ALMA-09-039620 AlmaLinux OS 9 must have the packages required for encrypting offloaded audit logs installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y rsyslog-gnutls
:
CIS_COMMANDS

setting 1.311 all review 'ALMA-09-040170 AlmaLinux OS 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/clientalive.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.313 all review 'ALMA-09-040500 AlmaLinux OS 9 must terminate idle user sessions.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
mkdir -p /etc/systemd/logind.conf.d/

systemctl restart systemd-logind
:
CIS_COMMANDS

setting 1.314 all review 'ALMA-09-040720 AlmaLinux OS 9 must disable access to network bpf system call from nonprivileged processes.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.unprivileged_bpf_disabled = 1" > /etc/sysctl.d/60-bpf.conf

sysctl --system
:
CIS_COMMANDS

setting 1.315 all review 'ALMA-09-040830 AlmaLinux OS 9 must restrict exposed kernel pointer addresses access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.kptr_restrict = 1" > /etc/sysctl.d/60-kptr.conf

sysctl --system
:
CIS_COMMANDS

setting 1.316 all review 'ALMA-09-040940 AlmaLinux OS 9 must restrict usage of ptrace to descendant processes.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.yama.ptrace_scope = 1" > /etc/sysctl.d/60-ptrace.conf

sysctl --system
:
CIS_COMMANDS

setting 1.317 all review 'ALMA-09-041050 AlmaLinux OS 9 must restrict access to the kernel message buffer.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.dmesg_restrict = 1 > /etc/sysctl.d/60-dmesg.conf"

sysctl --system
:
CIS_COMMANDS

setting 1.318 all review 'ALMA-09-041160 AlmaLinux OS 9 must prevent kernel profiling by nonprivileged users.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.perf_event_paranoid = 2" > /etc/sysctl.d/60-perf.conf

sysctl --system
:
CIS_COMMANDS

setting 1.319 all review 'ALMA-09-041270 AlmaLinux OS 9 must only allow the use of DOD PKI-established certificate authorities for authentication in the establishment of protected sessions to the operating system.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
trust dump --filter "pkcs11:id=%7C%42%96%AE%DE%4B%48%3B%FA%92%F8%9E%8C%CF%6D%8B%A9%72%37%95;type=cert" > /etc/pki/ca-trust/source/blocklist/ISRGRootX2
update-ca-trust

trust list --filter=blocklist
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled systemd-journald
cis_svc running systemd-journald
CIS_CHECK
setting 1.320 all review 'ALMA-09-041490 AlmaLinux OS 9 systemd-journald service must be enabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now systemd-journald
:
CIS_COMMANDS

setting 1.322 all review 'ALMA-09-041930 AlmaLinux OS 9 must use a Linux Security Module configured to enforce limits on system services.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --args="selinux=1 enforcing=1" --update-kernel=ALL
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils
CIS_CHECK
setting 1.323 all review 'ALMA-09-042040 AlmaLinux OS 9 must have the policycoreutils package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y policycoreutils
:
CIS_COMMANDS

setting 1.324 all review 'ALMA-09-042150 Any AlmaLinux OS 9 world-writable directories must be owned by root, sys, bin, or an application user.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [Public Directory]
:
CIS_COMMANDS

setting 1.325 all review 'ALMA-09-042260 A sticky bit must be set on all AlmaLinux OS 9 public directories.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod a+t [World-Writable Directory]
:
CIS_COMMANDS

setting 1.327 all review 'ALMA-09-042480 AlmaLinux OS 9 must be configured to use TCP syncookies.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo 'net.ipv4.tcp_syncookies = 1' > /etc/sysctl.d/60-syncookies.conf

sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled sshd
cis_svc running sshd
CIS_CHECK
setting 1.329 all review 'ALMA-09-042810 All AlmaLinux OS 9 networked systems must implement SSH to protect the confidentiality and integrity of transmitted and received information, including information being prepared for transmission.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now sshd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-server
CIS_CHECK
setting 1.330 all review 'ALMA-09-042920 All AlmaLinux OS 9 networked systems must have the OpenSSH server installed.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
dnf install -y openssh-server
:
CIS_COMMANDS

setting 1.331 all review 'ALMA-09-043030 AlmaLinux OS 9 must not allow users to override SSH environment variables.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "PermitUserEnvironment no" > /etc/ssh/sshd_config.d/environment.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.333 all review 'ALMA-09-043250 AlmaLinux OS 9 wireless network adapters must be disabled.' 'the benchmark does not say that it can be automated; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
nmcli radio all off
:
CIS_COMMANDS

setting 1.334 all review 'ALMA-09-043800 AlmaLinux OS 9 must not show boot up messages.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args=quiet
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log
CIS_CHECK
setting 1.335 all review 'ALMA-09-043910 AlmaLinux OS 9 /var/log directory must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/messages
CIS_CHECK
setting 1.336 all review 'ALMA-09-044020 AlmaLinux OS 9 /var/log/messages file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/messages
CIS_CHECK
setting 1.337 all review 'ALMA-09-044130 AlmaLinux OS 9 /var/log/messages file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/messages
CIS_CHECK
setting 1.338 all review 'ALMA-09-044240 AlmaLinux OS 9 /var/log/messages file must have mode 0640 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 1.339 all review 'ALMA-09-044350 AlmaLinux OS 9 /var/log directory must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 1.340 all review 'ALMA-09-044460 AlmaLinux OS 9 /var/log directory must have mode 0755 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0755 /var/log
:
CIS_COMMANDS

setting 1.341 all review 'ALMA-09-044570 AlmaLinux OS 9 must implement nonexecutable data to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --remove-args=noexec
:
CIS_COMMANDS

setting 1.342 all review 'ALMA-09-044680 AlmaLinux OS 9 must enable mitigations against processor-based vulnerabilities.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="pti=on"
:
CIS_COMMANDS

setting 1.343 all review 'ALMA-09-044790 AlmaLinux OS 9 must clear memory when it is freed to prevent use-after-free attacks.' 'the benchmark does not say that it can be automated; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="init_on_free=1"

sudo grub2-mkconfig -o /boot/grub2/grub.cfg

sudo reboot
:
CIS_COMMANDS

setting 1.344 all review 'ALMA-09-044900 AlmaLinux OS 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo 'kernel.randomize_va_space = 2' > /etc/sysctl.d/60-aslr.conf

sysctl --system
:
CIS_COMMANDS

setting 1.345 all review 'ALMA-09-045120 AlmaLinux OS 9 must remove all software components after updated versions have been installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf config-manager --setopt clean_requirements_on_remove=1 --save
:
CIS_COMMANDS

setting 1.348 all review 'ALMA-09-045340 AlmaLinux OS 9 must have the Advanced Intrusion Detection Environment (AIDE) package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y aide

/usr/sbin/aide --init

mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz

/usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.349 all review 'ALMA-09-045450 AlmaLinux OS 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
more /etc/cron.d/0aide
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /etc/audit/auditd.conf
CIS_CHECK
setting 1.351 all review 'ALMA-09-045780 AlmaLinux OS 9 /etc/audit/auditd.conf file must have 0640 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.352 all review 'ALMA-09-045890 AlmaLinux OS 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /etc/audit/rules.d/*.rules /etc/audit/auditd.conf /etc/audit/audit.rules
:
CIS_COMMANDS

setting 1.353 all review 'ALMA-09-046000 Successful/unsuccessful uses of the init command in AlmaLinux OS 9 must generate an audit record.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.354 all review 'ALMA-09-046220 AlmaLinux OS 9 must generate audit records for any use of the "poweroff" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.355 all review 'ALMA-09-046330 AlmaLinux OS 9 must generate audit records for any use of the "reboot" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.356 all review 'ALMA-09-046440 AlmaLinux must generate audit records for any use of the "shutdown" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.358 all review 'ALMA-09-046660 AlmaLinux OS 9 must audit all uses of the delete_module, init_module and finit_module system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.359 all review 'ALMA-09-046770 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/tallylog.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audit
CIS_CHECK
setting 1.361 all review 'ALMA-09-047100 The audit package must be installed on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y audit
:
CIS_COMMANDS

setting 1.362 all review 'ALMA-09-047540 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.363 all review 'ALMA-09-047650 AlmaLinux OS 9 must generate audit records for any use of the "mount" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.364 all review 'ALMA-09-047760 AlmaLinux OS 9 must generate audit records for any use of the "umount" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.365 all review 'ALMA-09-047870 Successful/unsuccessful uses of the umount2 system call in AlmaLinux OS 9 must generate an audit record.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.366 all review 'ALMA-09-047980 AlmaLinux OS 9 must enable auditing of processes that start prior to the audit daemon.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="audit=1"
:
CIS_COMMANDS

setting 1.367 all review 'ALMA-09-048090 AlmaLinux OS 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.368 all review 'ALMA-09-048200 AlmaLinux OS 9 must generate audit records for any use of the "chacl" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.369 all review 'ALMA-09-048310 AlmaLinux OS 9 must generate audit records for any use of the "chage" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.370 all review 'ALMA-09-048420 AlmaLinux OS 9 must generate audit records for any use of the "chcon" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.371 all review 'ALMA-09-048530 AlmaLinux OS 9 must audit all uses of the chmod, fchmod, and fchmodat system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.372 all review 'ALMA-09-048640 AlmaLinux OS 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.373 all review 'ALMA-09-048750 AlmaLinux OS 9 must generate audit records for any use of the "chsh" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.374 all review 'ALMA-09-048860 AlmaLinux OS 9 must generate audit records for any use of the "crontab" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.375 all review 'ALMA-09-048865 AlmaLinux OS 9 must audit any script or executable called by cron as root or by any privileged user.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.376 all review 'ALMA-09-048970 AlmaLinux OS 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.377 all review 'ALMA-09-049080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.378 all review 'ALMA-09-049190 AlmaLinux OS 9 must generate audit records for any use of the "gpasswd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.379 all review 'ALMA-09-049300 AlmaLinux OS 9 must audit all uses of the kmod command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.380 all review 'ALMA-09-049410 AlmaLinux OS 9 must generate audit records for any use of the "newgrp" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.381 all review 'ALMA-09-049520 AlmaLinux OS 9 must generate audit records for any use of the "passwd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.382 all review 'ALMA-09-049630 AlmaLinux OS 9 must generate audit records for any use of the "postdrop" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.383 all review 'ALMA-09-049740 AlmaLinux OS 9 must generate audit records for any use of the "postqueue" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.384 all review 'ALMA-09-049850 AlmaLinux OS 9 must generate audit records for any use of the "su" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.385 all review 'ALMA-09-049960 AlmaLinux OS 9 must generate audit records for any use of the "sudo" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.386 all review 'ALMA-09-050070 AlmaLinux OS 9 must generate audit records for any use of the "semanage" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.387 all review 'ALMA-09-050180 AlmaLinux OS 9 must generate audit records for any use of the "setfacl" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.388 all review 'ALMA-09-050290 AlmaLinux OS 9 must generate audit records for any use of the "setfiles" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.389 all review 'ALMA-09-050400 AlmaLinux OS 9 must generate audit records for any use of the "setsebool" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.390 all review 'ALMA-09-050510 AlmaLinux OS 9 must generate audit records for any use of the "ssh-agent" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.391 all review 'ALMA-09-050620 AlmaLinux OS 9 must generate audit records for any use of the "ssh-keysign" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.392 all review 'ALMA-09-050730 AlmaLinux OS 9 must generate audit records for any use of the "sudoedit" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.393 all review 'ALMA-09-050840 AlmaLinux OS 9 must generate audit records for any use of the "pam_timestamp_check" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.394 all review 'ALMA-09-050950 AlmaLinux OS 9 must generate audit records for any use of the "unix_chkpwd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.395 all review 'ALMA-09-051060 AlmaLinux OS 9 must generate audit records for any use of the "unix_update" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.396 all review 'ALMA-09-051170 AlmaLinux OS 9 must generate audit records for any use of the "userhelper" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.397 all review 'ALMA-09-051280 AlmaLinux OS 9 must generate audit records for any use of the "usermod" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.398 all review 'ALMA-09-051390 AlmaLinux OS 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audispd-plugins
CIS_CHECK
setting 1.402 all review 'ALMA-09-052160 AlmaLinux OS 9 audispd-plugins package must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y audispd-plugins
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
CIS_CHECK
setting 1.409 all review 'ALMA-09-052930 AlmaLinux OS 9 must have the rsyslog package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 1.411 all review 'ALMA-09-053150 The rsyslog service on AlmaLinux OS 9 must be active.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now rsyslog
:
CIS_COMMANDS

setting 1.417 all review 'ALMA-09-053920 AlmaLinux OS 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
newaliases
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled auditd
cis_svc running auditd
CIS_CHECK
setting 1.425 all review 'ALMA-09-054910 The auditd service must be enabled on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now auditd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled chronyd
cis_svc running chronyd
CIS_CHECK
setting 1.426 all review 'ALMA-09-055130 The chronyd service must be enabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now chronyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present chrony
CIS_CHECK
setting 1.427 all review 'ALMA-09-055240 AlmaLinux OS 9 must have the chrony package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install -y chrony
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /var/log/audit
CIS_CHECK
setting 1.429 all review 'ALMA-09-055680 AlmaLinux OS 9 audit log directory must be owned by root to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root:root /var/log/audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0700 /var/log/audit
CIS_CHECK
setting 1.430 all review 'ALMA-09-055790 AlmaLinux OS 9 audit log directory must have 0700 permissions to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0700 /var/log/audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/audit/audit.log
CIS_CHECK
setting 1.431 all review 'ALMA-09-055900 AlmaLinux OS 9 audit logs must be owned by the root group to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /var/log/audit/audit.log
:
CIS_COMMANDS

setting 1.432 all review 'ALMA-09-056010 AlmaLinux OS 9 audit logs must be owned by root to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /var/log/audit/*
:
CIS_COMMANDS

setting 1.433 all review 'ALMA-09-056120 AlmaLinux OS 9 audit logs must have 0600 permissions to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0600 /var/log/audit/*
:
CIS_COMMANDS

setting 1.434 all review 'ALMA-09-056230 AlmaLinux OS 9 audit tools must be group-owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.435 all review 'ALMA-09-056340 AlmaLinux OS 9 audit tools must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [audit_tool]
:
CIS_COMMANDS

setting 1.436 all review 'ALMA-09-056560 AlmaLinux OS 9 audit tools must have a mode of 0755 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [audit_tool]
:
CIS_COMMANDS


progress "finished"
echo
if [ "$CHECK" = 1 ]; then
    echo "$passed pass, $failed fail, $manual to check by hand, $other for another profile. Nothing was changed. Report: $LOG"
    [ "$failed" = 0 ]
elif [ "$APPLY" = 1 ]; then
    finish_backup
    echo "$done_count done, $failed failed, $review left to review, $other for another profile. Log: $LOG"
    [ -z "$BACKUP_DIR" ] || echo "To undo: sudo $0 --undo $BACKUP_DIR --apply"
    [ "$failed" = 0 ]
else
    echo "$ready ready, $review to review, $other for another profile. Nothing was changed."
fi
