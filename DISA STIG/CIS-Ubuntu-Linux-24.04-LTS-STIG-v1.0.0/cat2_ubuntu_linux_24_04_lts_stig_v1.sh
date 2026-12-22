#!/usr/bin/env bash
# CIS Ubuntu Linux 24.04 LTS STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh                             list the settings, change nothing
#   ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_ubuntu_linux_24_04_lts_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ubuntu'; WANT_VERSION='24.04'
NAME='cat2_ubuntu_linux_24_04_lts_stig_v1'; PRODUCT='Ubuntu Linux 24.04 LTS STIG'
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

TOTAL=125; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'UBTU-24-90890 The operating system must use cryptographic mechanisms to protect the integrity of audit tools. (Automated)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
Audit Tools
/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present aide
CIS_CHECK
setting 1.6 all ready 'UBTU-24-100100 The operating system must use a file integrity tool to verify correct operation of all security functions. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt install -y aide
:
CIS_COMMANDS

setting 1.7 all review 'UBTU-24-100110 The operating system must configure AIDE to perform file integrity checking on the file system. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo aideinit
Running aide --init..

sudo cp -p /var/lib/aide/aide.db.new /var/lib/aide/aide.db

sudo aide -c /etc/aide/aide.conf --check
:
CIS_COMMANDS

setting 1.8 all review 'UBTU-24-100120 The operating system must be configured so that the script that runs each 30 days or less to check file integrity is the default. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
cd /tmp; apt download aide-common

dpkg-deb --fsys-tarfile /tmp/aide-common_*.deb | sudo tar -x --wildcards ./usr/share/aide/config/cron.daily/dailyaidecheck* -C /

sudo cp -f /usr/share/aide/config/cron.daily/aide /etc/cron.daily/dailyaidecheck*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
cis_svc enabled rsyslog.service
cis_svc running rsyslog.service
CIS_CHECK
setting 1.10 all ready 'UBTU-24-100200 The operating system must be configured to preserve log records from failure events. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install -y rsyslog

sudo systemctl enable rsyslog.service --now
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present ufw
CIS_CHECK
setting 1.11 all ready 'UBTU-24-100300 The operating system must have an application firewall installed in order to control remote access methods. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt install -y ufw
:
CIS_COMMANDS

setting 1.12 all review 'UBTU-24-100310 The operating system must enable and run the Uncomplicated Firewall (ufw). (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo ufw enable
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present auditd
CIS_CHECK
setting 1.13 all ready 'UBTU-24-100400 The operating system must have the "auditd" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install -y auditd
:
CIS_COMMANDS

setting 1.14 all review 'UBTU-24-100410 The operating system must produce audit records and reports containing information to establish when, where, what type, the source, and the outcome for all DOD-defined auditable events and actions in ... (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
systemctl is-enabled auditd.service
enabled
systemctl is-active auditd.service
active

sudo systemctl enable auditd.service --now
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present apparmor
CIS_CHECK
setting 1.16 all ready 'UBTU-24-100500 The operating system must have the "apparmor" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install -y apparmor
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled apparmor.service
cis_svc running apparmor.service
CIS_CHECK
setting 1.17 all ready 'UBTU-24-100510 The operating system must be configured to use AppArmor. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable apparmor.service --now
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpam-pwquality
CIS_CHECK
setting 1.18 all ready 'UBTU-24-100600 The operating system must have the "libpam-pwquality" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt install -y libpam-pwquality
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sssd
cis_pkg present libpam-sss
cis_pkg present libnss-sss
CIS_CHECK
setting 1.19 all ready 'UBTU-24-100650 The operating system must have the "SSSD" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt install -y sssd
sudo apt install -y libpam-sss
sudo apt install -y libnss-sss
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled sssd.service
cis_svc running sssd.service
CIS_CHECK
setting 1.20 all ready 'UBTU-24-100660 The operating system must use the "SSSD" package for multifactor authentication services. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable sssd.service

sudo systemctl start sssd.service
:
CIS_COMMANDS

setting 1.24 all review 'UBTU-24-100820 The operating system must configure the SSH daemon to use FIPS 140-3-approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.25 all review 'UBTU-24-100830 The operating system must configure the SSH daemon to use Message Authentication Codes (MACs) employing FIPS 140-3-approved cryptographic hashes to prevent the unauthorized disclosure of information ... (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl reload sshd.service
:
CIS_COMMANDS

setting 1.26 all review 'UBTU-24-100840 The operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.27 all review 'UBTU-24-100850 The operating system must configure the SSH client to use FIPS 140-3 approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart ssh
:
CIS_COMMANDS

setting 1.28 all review 'UBTU-24-100860 The operating system'\''s SSH client must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart ssh
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc-pkcs11
CIS_CHECK
setting 1.29 all ready 'UBTU-24-100900 The operating system must accept personal identity verification (PIV) credentials. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install -y opensc-pkcs11
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpam-pkcs11
CIS_CHECK
setting 1.30 all ready 'UBTU-24-100910 The operating system must accept Personal Identity Verification (PIV) credentials managed through the Privileged Access Management (PAM) framework. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install -y libpam-pkcs11
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present vlock
CIS_CHECK
setting 1.31 all ready 'UBTU-24-101000 The operating system must allow users to directly initiate a session lock for all connection types. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install -y vlock
:
CIS_COMMANDS

setting 1.33 all review 'UBTU-24-102010 The operating system must initiate session audits at system startup. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo update-grub
:
CIS_COMMANDS

setting 1.35 all ready 'UBTU-24-200020 The operating system must initiate a graphical session lock after 15 minutes of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
gsettings set org.gnome.desktop.screensaver lock-enabled true
gsettings set org.gnome.desktop.screensaver lock-delay 0
gsettings set org.gnome.desktop.session idle-delay 600
:
CIS_COMMANDS

setting 1.36 all ready 'UBTU-24-200040 The operating system must retain a user'\''s session lock until that user reestablishes access using established identification and authentication procedures. (Automated)' '' <<'CIS_COMMANDS'
set -e
gsettings set org.gnome.desktop.screensaver lock-enabled true
:
CIS_COMMANDS

setting 1.37 all review 'UBTU-24-200060 The operating system must automatically terminate a user session after inactivity timeouts have expired. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
export TMOUT=600
:
CIS_COMMANDS

setting 1.38 all review 'UBTU-24-200090 The operating system must monitor remote access methods. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.39 all review 'UBTU-24-200250 The operating system must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.40 all ready 'UBTU-24-200260 The operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.41 all review 'UBTU-24-200280 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.42 all review 'UBTU-24-200290 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.43 all review 'UBTU-24-200300 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.44 all review 'UBTU-24-200310 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.45 all review 'UBTU-24-200320 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.46 all review 'UBTU-24-200580 The operating system must prevent all software from executing at higher privilege levels than users executing the software and the audit system must be configured to audit the execution of privileged ... (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.48 all review 'UBTU-24-200640 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/^Banner/d' /etc/ssh/sshd_config
sudo sed -i '$aBanner /etc/issue.net' /etc/ssh/sshd_config

sudo systemctl -s SIGHUP kill sshd
:
CIS_COMMANDS

setting 1.49 all review 'UBTU-24-200650 The operating system must enable the graphical user logon banner to display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo dconf update
sudo systemctl restart gdm3
:
CIS_COMMANDS

setting 1.50 all review 'UBTU-24-200660 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo dconf update
sudo systemctl restart gdm3
:
CIS_COMMANDS

setting 1.51 all review 'UBTU-24-200680 Ubuntu 24.04 LTS must be configured to enforce the acknowledgement of the Standard Mandatory DOD Notice and Consent Banner for all SSH connections. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo vi /etc/profile.d/ssh_confirm.sh
#!/bin/bash
if [ -n "$SSH_CLIENT" ] || [ -n "$SSH_TTY" ]; then
        while true; do
                read -p "
You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.
Do you agree? [y/N] " yn
                case $yn in
                        [Yy]* ) break ;;
                        [Nn]* ) exit 1 ;;
                esac
        done
fi
:
CIS_COMMANDS

setting 1.53 all ready 'UBTU-24-300006 The operating system library files must have mode "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.54 all ready 'UBTU-24-300007 The operating system library files must be owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /usr/lib /lib64 ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.55 all ready 'UBTU-24-300008 The operating system library directories must be owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /usr/lib /lib64 ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.56 all review 'UBTU-24-300009 The operating system library files must be group-owned by "root". (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.57 all ready 'UBTU-24-300010 The operating system library directories must be group-owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /usr/lib /lib64 ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.58 all ready 'UBTU-24-300011 The operating system must have system commands set to a mode of "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.59 all review 'UBTU-24-300012 The operating system must have system commands owned by "root" or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.60 all review 'UBTU-24-300013 The operating system must have system commands group-owned by "root" or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [SYSTEMACCOUNT] [FILE]
:
CIS_COMMANDS

setting 1.66 all review 'UBTU-24-300023 The operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.72 all review 'UBTU-24-300029 The operating system must generate audit records for all events that affect the systemd journal files. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.75 all review 'UBTU-24-300039 The operating system must disable automatic mounting of Universal Serial Bus (USB) mass storage driver. (Automated)' 'USB drives stop working' <<'CIS_COMMANDS'
set -e
sudo su -c "echo install usb-storage /bin/true >> /etc/modprobe.d/DISASTIG.conf"

sudo su -c "echo blacklist usb-storage >> /etc/modprobe.d/DISASTIG.conf"
:
CIS_COMMANDS

setting 1.76 all review 'UBTU-24-300041 The operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo ufw allow <direction> <port/protocol/service>

sudo ufw deny <direction> <port/protocol/service>
:
CIS_COMMANDS

setting 1.81 all review 'UBTU-24-400110 The operating system must prevent direct login into the root account. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd -l root
:
CIS_COMMANDS

setting 1.92 all review 'UBTU-24-400360 Ubuntu 24.04 LTS, for PKI-based authentication, SSSD must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sssd/sssd.conf
[sssd]
services = nss,pam,ssh
config_file_version = 2
[pam]
pam_cert_auth = True
[domain/example.com]
ldap_user_certificate = usercertificate;binary
certificate_verification = ca_cert,ocsp
ca_cert = /etc/ssl/certs/ca-certificates.crt
:
CIS_COMMANDS

setting 1.97 all review 'UBTU-24-500010 The operating system must generate audit records for privileged activities, nonlocal maintenance, diagnostic sessions and other system-level access. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.98 all review 'UBTU-24-500050 The operating system must use strong authenticators in establishing nonlocal maintenance and diagnostic sessions. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.99 all review 'UBTU-24-600000 The operating system must immediately terminate all network connections associated with SSH traffic after a period of inactivity. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.100 all review 'UBTU-24-600010 The operating system must immediately terminate all network connections associated with SSH traffic at the end of the session or after 10 minutes of inactivity. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.102 all review 'UBTU-24-600060 The operating system must use DOD PKI-established certificate authorities for verification of the establishment of protected sessions. (Automated)' 'it turns off every trusted certificate authority except DoD PKI, so HTTPS and apt stop working unless the DoD certificates are installed first' <<'CIS_COMMANDS'
set -e
sudo sed -i -E 's/^([^!#]+)/!\1/' /etc/ca-certificates.conf

sudo update-ca-certificates
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled kdump.service
CIS_CHECK
setting 1.103 all ready 'UBTU-24-600070 The operating system must disable kernel core dumps so that it can fail to a secure state if system initialization fails, shutdown fails or aborts fail. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.107 all review 'UBTU-24-600150 The operating system must set a sticky bit on all public directories to prevent unauthorized and unintended information transferred via shared system resources. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod +t  <public_directory_name>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.tcp_syncookies 1
CIS_CHECK
setting 1.110 all review 'UBTU-24-600190 The operating system must be configured to use TCP syncookies. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.tcp_syncookies=1
:
CIS_COMMANDS

setting 1.111 all review 'UBTU-24-600200 The operating system must configure the Uncomplicated Firewall (ufw) to rate-limit impacted network interfaces. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo ufw enable

sudo ss -l46ut
Netid               State                Recv-Q                Send-Q
Local Address:Port                               Peer Address:Port
Process
tcp                 LISTEN               0                     128
[::]:ssh                                        [::]:*

sudo ufw limit <service_name>

sudo ufw limit in on ens160
:
CIS_COMMANDS

setting 1.112 all review 'UBTU-24-600230 The operating system must disable all wireless network adapters. (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
ls -L -d /sys/class/net/*/wireless | xargs dirname | xargs basename

sudo ifdown <interface name>

basename $(readlink -f /sys/class/net/<interface name>/device/driver)

sudo modprobe -r <module name>
:
CIS_COMMANDS

setting 1.113 all ready 'UBTU-24-700010 The operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /var/log -perm /137 ! -name '*[bw]tmp' ! -name '*lastlog' -type f -exec chmod 640 '{}' \;
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 740 /usr/bin/journalctl
CIS_CHECK
setting 1.115 all ready 'UBTU-24-700030 The operating system must be configured so that the "journalctl" command is not accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 740 /usr/bin/journalctl
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /usr/bin/journalctl
CIS_CHECK
setting 1.116 all ready 'UBTU-24-700040 The operating system must be configured so that the "journalctl" command is owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /usr/bin/journalctl
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /usr/bin/journalctl
CIS_CHECK
setting 1.117 all ready 'UBTU-24-700050 The operating system must be configured so that the "journalctl" command is group-owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown :root /usr/bin/journalctl
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' syslog /var/log
CIS_CHECK
setting 1.122 all ready 'UBTU-24-700100 The operating system must configure the "/var/log" directory to be group-owned by "syslog". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp syslog /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 1.123 all ready 'UBTU-24-700110 The operating system must configure the "/var/log" directory to be owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 1.124 all ready 'UBTU-24-700120 (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' adm /var/log/syslog
CIS_CHECK
setting 1.125 all ready 'UBTU-24-700130 The operating system must configure the "/var/log/syslog" file to be group-owned by "adm". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp adm /var/log/syslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner syslog '' /var/log/syslog
CIS_CHECK
setting 1.126 all ready 'UBTU-24-700140 The operating system must configure "/var/log/syslog" file to be owned by "syslog". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown syslog /var/log/syslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/syslog
CIS_CHECK
setting 1.127 all ready 'UBTU-24-700150 The operating system must configure "/var/log/syslog" file with mode "640" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/syslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.randomize_va_space 2
CIS_CHECK
setting 1.129 all ready 'UBTU-24-700310 The operating system must implement address space layout randomization to protect its memory from unauthorized code execution. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.132 all ready 'UBTU-24-900040 The operating system must be configured so that audit configuration files are not write-accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
shopt -s nullglob
sudo chmod -R 0640 /etc/audit/audit*.{rules,conf} /etc/audit/rules.d/*
:
CIS_COMMANDS

setting 1.133 all ready 'UBTU-24-900050 The operating system must permit only authorized accounts to own the audit configuration files. (Automated)' '' <<'CIS_COMMANDS'
set -e
shopt -s nullglob
sudo chown root /etc/audit/audit*.{rules,conf} /etc/audit/rules.d/*
:
CIS_COMMANDS

setting 1.134 all ready 'UBTU-24-900060 The operating system must permit only authorized groups to own the audit configuration files. (Automated)' '' <<'CIS_COMMANDS'
set -e
shopt -s nullglob
sudo chown :root /etc/audit/audit*.{rules,conf} /etc/audit/rules.d/*
:
CIS_COMMANDS

setting 1.135 all review 'UBTU-24-900070 The operating system must generate audit records for successful/unsuccessful uses of the su command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.136 all review 'UBTU-24-900080 The operating system must generate audit records for successful/unsuccessful uses of the chfn command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.137 all review 'UBTU-24-900090 The operating system must generate audit records for successful/unsuccessful uses of the mount command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.138 all review 'UBTU-24-900100 The operating system must generate audit records for successful/unsuccessful uses of the umount command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.139 all review 'UBTU-24-900110 The operating system must generate audit records for successful/unsuccessful uses of the ssh-agent command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.140 all review 'UBTU-24-900120 The operating system must generate audit records for successful/unsuccessful uses of the ssh-keysign command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.141 all review 'UBTU-24-900130 The operating system must generate audit records for any use of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.142 all review 'UBTU-24-900140 The operating system must generate audit records for successful/unsuccessful uses of the chown, fchown, fchownat, and lchown system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.143 all review 'UBTU-24-900150 The operating system must generate audit records for successful/unsuccessful uses of the chmod, fchmod, and fchmodat system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.144 all review 'UBTU-24-900160 The operating system must generate audit records for successful/unsuccessful uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.145 all review 'UBTU-24-900170 The operating system LTS must generate audit records for successful/unsuccessful uses of the sudo command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.146 all review 'UBTU-24-900180 The operating system must generate audit records for successful/unsuccessful uses of the sudoedit command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.147 all review 'UBTU-24-900190 The operating system must generate audit records for successful/unsuccessful uses of the chsh command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.148 all review 'UBTU-24-900200 The operating system must generate audit records for successful/unsuccessful uses of the newgrp command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.149 all review 'UBTU-24-900210 The operating system must generate audit records for successful/unsuccessful uses of the chcon command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.150 all review 'UBTU-24-900220 The operating system must generate audit records for successful/unsuccessful uses of the apparmor_parser command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.151 all review 'UBTU-24-900230 The operating system must generate audit records for successful/unsuccessful uses of the setfacl command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.152 all review 'UBTU-24-900240 The operating system must generate audit records for successful/unsuccessful uses of the chacl command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.153 all review 'UBTU-24-900250 The operating system must generate audit records for the use and modification of faillog file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.154 all review 'UBTU-24-900260 The operating system must generate audit records for the use and modification of the lastlog file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.155 all review 'UBTU-24-900270 The operating system must generate audit records for successful/unsuccessful uses of the passwd command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.156 all review 'UBTU-24-900280 The operating system must generate audit records for successful/unsuccessful uses of the unix_update command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.157 all review 'UBTU-24-900290 The operating system must generate audit records for successful/unsuccessful uses of the gpasswd command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.158 all review 'UBTU-24-900300 The operating system must generate audit records for successful/unsuccessful uses of the chage command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.159 all review 'UBTU-24-900310 The operating system must generate audit records for successful/unsuccessful uses of the usermod command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.160 all review 'UBTU-24-900320 The operating system must generate audit records for successful/unsuccessful uses of the crontab command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.161 all review 'UBTU-24-900330 The operating system must generate audit records for successful/unsuccessful uses of the pam_timestamp_check command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.162 all review 'UBTU-24-900340 The operating system must generate audit records for successful/unsuccessful uses of the init_module and finit_module system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.163 all review 'UBTU-24-900350 The operating system must generate audit records for successful/unsuccessful uses of the delete_module system call. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.164 all review 'UBTU-24-900510 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers file occur. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.165 all review 'UBTU-24-900520 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers.d directory occur. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.166 all review 'UBTU-24-900540 The operating system must generate audit records for any successful/unsuccessful use of unlink, unlinkat, rename, renameat, and rmdir system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.167 all review 'UBTU-24-900590 The operating system must generate audit records for the /var/log/wtmp file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.168 all review 'UBTU-24-900600 The operating system must generate audit records for the /var/run/utmp file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.169 all review 'UBTU-24-900610 The operating system must generate audit records for the /var/log/btmp file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.170 all review 'UBTU-24-900730 The operating system must generate audit records for successful/unsuccessful attempts to use modprobe command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.171 all review 'UBTU-24-900740 The operating system must generate audit records for successful/unsuccessful attempts to use the kmod command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.172 all review 'UBTU-24-900750 The operating system must generate audit records for successful/unsuccessful attempts to use the fdisk command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.178 all review 'UBTU-24-901230 The operating system must configure audit tools with a mode of "755" or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 <audit_tool_name>
:
CIS_COMMANDS

setting 1.179 all review 'UBTU-24-901240 The operating system must configure audit tools to be owned by "root". (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root <audit_tool_name>
:
CIS_COMMANDS

setting 1.180 all review 'UBTU-24-901250 The operating system must configure the audit tools to be group-owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown :root [audit_tool]
:
CIS_COMMANDS

setting 1.181 all ready 'UBTU-24-901260 The operating system must have directories that contain system commands set to a mode of "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.182 all ready 'UBTU-24-901270 The operating system must have directories that contain system commands owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.183 all ready 'UBTU-24-901280 The operating system must have directories that contain system commands group-owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.184 all ready 'UBTU-24-901300 The operating system must be configured so that audit log files are not read- or write-accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /var/log/audit/ ] || compgen -G '/var/log/audit/*' > /dev/null; then
   sudo chmod 600 /var/log/audit/*
fi
:
CIS_COMMANDS

setting 1.185 all ready 'UBTU-24-901310 The operating system must be configured to permit only authorized users ownership of the audit log files. (Automated)' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /var/log/audit/ ] || compgen -G '/var/log/audit/*' > /dev/null; then
   sudo chown root /var/log/audit/*
fi
:
CIS_COMMANDS

setting 1.186 all ready 'UBTU-24-901350 The operating system must permit only authorized groups ownership of the audit log files. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo sed -i '/^log_group/D' /etc/audit/auditd.conf
sudo sed -i /^log_file/a'log_group = root' /etc/audit/auditd.conf

sudo systemctl kill auditd -s SIGHUP
:
CIS_COMMANDS

setting 1.187 all review 'UBTU-24-901380 The operating system must be configured so that the audit log directory is not write-accessible by unauthorized users. (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo grep -iw ^log_file /etc/audit/auditd.conf
log_file = /var/log/audit/audit.log

sudo chmod -R  750 /var/log/audit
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
