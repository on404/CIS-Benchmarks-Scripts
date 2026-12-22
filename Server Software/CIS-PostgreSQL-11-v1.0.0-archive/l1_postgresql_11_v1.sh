#!/usr/bin/env bash
# CIS PostgreSQL 11 Benchmark v1.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_postgresql_11_v1.sh                             list the settings, change nothing
#   ./l1_postgresql_11_v1.sh --show                      list them with their commands and checks
#   ./l1_postgresql_11_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_postgresql_11_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_postgresql_11_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_postgresql_11_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_postgresql_11_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
NAME='l1_postgresql_11_v1'; PRODUCT='PostgreSQL 11'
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

TOTAL=15; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2 all review 'Ensure Installation of Binary Packages (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
whoami
root
yum remove -y $(rpm -qa|grep postgres)
:
CIS_COMMANDS

setting 2.1 all review 'Ensure the file permissions mask is correct (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
whoami
postgres
cd ~
ls -ld .{bash_profile,profile,bashrc}
ls: cannot access .profile: No such file or directory
ls: cannot access .bashrc: No such file or directory
-rwx------. 1 postgres postgres 267 Aug 14 12:59 .bash_profile
echo "umask 077" >> .bash_profile
source .bash_profile
umask
0077
:
CIS_COMMANDS

setting 2.2 all review 'Ensure the PostgreSQL pg_wheel group membership is correct (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
root
groupadd pg_wheel && getent group pg_wheel
pg_wheel:x:502:

whoami
root
gpasswd -a postgres pg_wheel
Adding user postgres to group pg_wheel
# verify membership
awk -F':' '/pg_wheel/{print $4}' /etc/group
postgres

whoami
root
gpasswd -d pg_wheel postgres
Removing user postgres from group pg_wheel
# verify the user was removed
awk -F':' '/pg_wheel/{print $4}' /etc/group
$
:
CIS_COMMANDS

setting 3.2 all review 'Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored)' 'it also needs file content or a setting that is not a command; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
vi ${PGDATA}/postgresql.conf

for this example we are logging the ddl and write operations pgaudit.log='ddl,write'
:
CIS_COMMANDS

setting 4.2 all review 'Ensure excessive administrative privileges are revoked (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
postgres
psql -c "ALTER ROLE appuser NOSUPERUSER;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOCREATEROLE;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOCREATEDB;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOREPLICATION;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOBYPASSRLS;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOINHERIT;"
ALTER ROLE

whoami
postgres
psql -c "\du appuser"
          List of roles
Role name | Attributes | Member of
----------+------------+-----------
appuser   |            | {}
:
CIS_COMMANDS

setting 4.3 all review 'Ensure excessive function privileges are revoked (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
sudo su - postgres
psql -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
:
CIS_COMMANDS

setting 4.5 all review 'Use pg_permission extension to audit object permissions (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
[root@centos7 ~]# whoami
root
[root@centos7 ~]# yum -y install postgresql11-devel
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
 * base: centos.mirrors.tds.net
 * extras: mirror.team-cymru.com
 * updates: mirrors.gigenet.com
1425 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package postgresql11-devel.x86_64 0:11.3-1PGDG.rhel7 will be installed
--> Processing Dependency: libicu-devel for package: postgresql11-devel-11.3-1PGDG.rhel7.x86_64
--> Running transaction check
---> Package libicu-devel.x86_64 0:50.1.2-17.el7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package             Arch     Version              Repository            Size =============================================================================Installing:
 postgresql11-devel  x86_64   11.3-1PGDG.rhel7     pgdg11               2.0 M Installing for dependencies:
 libicu-devel        x86_64   50.1.2-17.el7        base                 702 k Transaction Summary =============================================================================Install  1 Package (+1 Dependent package)
Total download size: 2.7 M
Installed size: 13 M
Downloading packages:
(1/2): libicu-devel-50.1.2-17.el7.x86_64.rpm
| 702 kB  00:00:00
(2/2): postgresql11-devel-11.3-1PGDG.rhel7.x86_64.rpm
| 2.0 MB  00:00:01 -----------------------------------------------------------------------------Total
1.9 MB/s | 2.7 MB  00:00:01
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : libicu-devel-50.1.2-17.el7.x86_64                          1/2
  Installing : postgresql11-devel-11.3-1PGDG.rhel7.x86_64                 2/2
  Verifying  : postgresql11-devel-11.3-1PGDG.rhel7.x86_64                 1/2
  Verifying  : libicu-devel-50.1.2-17.el7.x86_64                          2/2 Installed:
  postgresql11-devel.x86_64 0:11.3-1PGDG.rhel7
Dependency Installed:
  libicu-devel.x86_64 0:50.1.2-17.el7
Complete!
[root@instance-1 ~]# curl -L -o pg_permission_1.1.tgz https://github.com/cybertec-postgresql/pg_permission/archive/REL_1_1.tar.gz
  % Total  % Received % Xferd  Average Speed   Time    Time     Time  Current
                               Dload  Upload   Total   Spent    Left  Speed 100   142  0   142    0     0    581      0 --:--:-- --:--:-- --:--:--   579
  0     0  0  9437    0     0  24799      0 --:--:-- --:--:-- --:--:-- 24799 [root@instance-1 ~]# tar xf pg_permission_1.1.tgz
[root@instance-1 ~]# cd pg_permission-REL_1_1/
[root@instance-1 ~]# which pg_config
/usr/bin/which: no pg_config in (/usr/local/bin:/bin:/usr/bin:/usr/local/sbin:/usr/sbin)
[root@instance-1 ~]# export PATH=/usr/pgsql-11/bin:$PATH
[root@instance-1 ~]# which pg_config
/usr/pgsql-11/bin/pg_config
[root@instance-1 ~]# make install
/usr/bin/mkdir -p '/usr/pgsql-11/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-11/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-11/doc/extension'
/usr/bin/install -c -m 644 .//pg_permissions.control '/usr/pgsql-11/share/extension/'
/usr/bin/install -c -m 644 .//pg_permissions--*.sql  '/usr/pgsql-11/share/extension/'
/usr/bin/install -c -m 644 .//README.pg_permissions '/usr/pgsql-11/doc/extension/'
[root@instance-1 ~]# su - postgres
whoami
postgres
psql -c "create extension pg_permissions;"
CREATE EXTENSION
:
CIS_COMMANDS

setting 4.7 all review 'Ensure the set_user extension is installed (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
[root@centos7 ~]# whoami
root
[root@centos7 ~]# yum -y install postgresql11-devel
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
 * base: centos.mirrors.tds.net
 * extras: mirror.team-cymru.com
 * updates: mirrors.gigenet.com
1425 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package postgresql11-devel.x86_64 0:11.3-1PGDG.rhel7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package             Arch     Version              Repository            Size =============================================================================Installing:
 postgresql11-devel  x86_64   11.3-1PGDG.rhel7     pgdg11               2.0 M Transaction Summary =============================================================================Install  1 Package
Total download size: 2.0 M
Installed size: 9.3 M
Downloading packages:
postgresql11-devel-11.3-1PGDG.rhel7.x86_64.rpm             | 2.0 MB  00:00:02 Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : postgresql11-devel-11.3-1PGDG.rhel7.x86_64                 1/1
  Verifying  : postgresql11-devel-11.3-1PGDG.rhel7.x86_64                 1/1 Installed:
  postgresql11-devel.x86_64 0:11.3-1PGDG.rhel7
Complete!
[root@centos7 ~]# yum install -y centos-release-scl
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
 * base: centos.mirrors.tds.net
 * extras: mirror.team-cymru.com
 * updates: mirrors.cmich.edu
1425 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package centos-release-scl.noarch 0:2-3.el7.centos will be installed
--> Processing Dependency: centos-release-scl-rh for package: centos-release-scl-2-3.el7.centos.noarch
--> Running transaction check
---> Package centos-release-scl-rh.noarch 0:2-3.el7.centos will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package               Arch     Version            Repository            Size =============================================================================Installing:
 centos-release-scl    noarch   2-3.el7.centos     extras                12 k Installing for dependencies:
 centos-release-scl-rh noarch   2-3.el7.centos     extras                12 k Transaction Summary =============================================================================Install  1 Package (+1 Dependent package)
Total download size: 24 k
Installed size: 39 k
Is this ok [y/d/N]: y
Downloading packages:
(1/2): centos-release-scl-rh-2-3.el7.centos.noarch.rpm     |  12 kB  00:00:00 (2/2): centos-release-scl-2-3.el7.centos.noarch.rpm        |  12 kB  00:00:00 -----------------------------------------------------------------------------Total
144 kB/s |  24 kB  00:00:00
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : centos-release-scl-rh-2-3.el7.centos.noarch                1/2
  Installing : centos-release-scl-2-3.el7.centos.noarch                   2/2
  Verifying  : centos-release-scl-2-3.el7.centos.noarch                   1/2
  Verifying  : centos-release-scl-rh-2-3.el7.centos.noarch                2/2 Installed:
  centos-release-scl.noarch 0:2-3.el7.centos
Dependency Installed:
  centos-release-scl-rh.noarch 0:2-3.el7.centos
Complete!
[root@centos7 ~]# yum -y install llvm-toolset-7-clang
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
 * base: centos.mirrors.tds.net
 * centos-sclo-rh: mirror.genesisadaptive.com
 * centos-sclo-sclo: mirror.jaleco.com
 * extras: mirror.team-cymru.com
 * updates: mirror.jaleco.com
1425 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package llvm-toolset-7-clang.x86_64 0:5.0.1-4.el7 will be installed
--> Processing Dependency: llvm-toolset-7-clang-libs(x86-64) = 5.0.1-4.el7 for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: llvm-toolset-7-runtime for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclang.so.5(LLVM_5.0)(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libLLVM-5.0.so(LLVM_5.0)(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangToolingCore.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangTooling.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangStaticAnalyzerFrontend.so.5()(64bit) for
package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangSerialization.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangRewriteFrontend.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangRewrite.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangParse.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangLex.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangIndex.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangFrontendTool.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangFrontend.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangFormat.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangDriver.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangCodeGen.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangBasic.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclangAST.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libclang.so.5()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Processing Dependency: libLLVM-5.0.so()(64bit) for package: llvm-toolset-7-clang-5.0.1-4.el7.x86_64
--> Running transaction check
---> Package llvm-toolset-7-clang-libs.x86_64 0:5.0.1-4.el7 will be installed
--> Processing Dependency: llvm-toolset-7-libomp(x86-64) >= 5.0.1 for
package: llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64
--> Processing Dependency: llvm-toolset-7-compiler-rt(x86-64) >= 5.0.1 for
package: llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64
--> Processing Dependency: devtoolset-7-libstdc++-devel for package: llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64
--> Processing Dependency: devtoolset-7-gcc-c++ for package: llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64
---> Package llvm-toolset-7-llvm-libs.x86_64 0:5.0.1-8.el7 will be installed
---> Package llvm-toolset-7-runtime.x86_64 0:5.0.1-4.el7 will be installed
--> Processing Dependency: scl-utils for package: llvm-toolset-7-runtime-5.0.1-4.el7.x86_64
--> Running transaction check
---> Package devtoolset-7-gcc-c++.x86_64 0:7.3.1-5.15.el7 will be installed
--> Processing Dependency: devtoolset-7-gcc = 7.3.1-5.15.el7 for package: devtoolset-7-gcc-c++-7.3.1-5.15.el7.x86_64
--> Processing Dependency: devtoolset-7-runtime for package: devtoolset-7-gcc-c++-7.3.1-5.15.el7.x86_64
---> Package devtoolset-7-libstdc++-devel.x86_64 0:7.3.1-5.15.el7 will be installed
---> Package llvm-toolset-7-compiler-rt.x86_64 0:5.0.1-2.el7 will be installed
---> Package llvm-toolset-7-libomp.x86_64 0:5.0.1-2.el7 will be installed
---> Package scl-utils.x86_64 0:20130529-19.el7 will be installed
--> Running transaction check
---> Package devtoolset-7-gcc.x86_64 0:7.3.1-5.15.el7 will be installed
--> Processing Dependency: devtoolset-7-binutils >= 2.22.52.0.1 for package: devtoolset-7-gcc-7.3.1-5.15.el7.x86_64
---> Package devtoolset-7-runtime.x86_64 0:7.1-4.el7 will be installed
--> Processing Dependency: /usr/sbin/semanage for package: devtoolset-7-runtime-7.1-4.el7.x86_64
--> Processing Dependency: /usr/sbin/semanage for package: devtoolset-7-runtime-7.1-4.el7.x86_64
--> Running transaction check
---> Package devtoolset-7-binutils.x86_64 0:2.28-11.el7 will be installed
---> Package policycoreutils-python.x86_64 0:2.5-29.el7_6.1 will be installed
--> Processing Dependency: setools-libs >= 3.3.8-4 for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libsemanage-python >= 2.5-14 for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: audit-libs-python >= 2.1.3-4 for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: python-IPy for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libqpol.so.1(VERS_1.4)(64bit) for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libqpol.so.1(VERS_1.2)(64bit) for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libcgroup for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libapol.so.4(VERS_4.0)(64bit) for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: checkpolicy for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libqpol.so.1()(64bit) for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Processing Dependency: libapol.so.4()(64bit) for package: policycoreutils-python-2.5-29.el7_6.1.x86_64
--> Running transaction check
---> Package audit-libs-python.x86_64 0:2.8.4-4.el7 will be installed
---> Package checkpolicy.x86_64 0:2.5-8.el7 will be installed
---> Package libcgroup.x86_64 0:0.41-20.el7 will be installed
---> Package libsemanage-python.x86_64 0:2.5-14.el7 will be installed
---> Package python-IPy.noarch 0:0.75-6.el7 will be installed
---> Package setools-libs.x86_64 0:3.3.8-4.el7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package                      Arch     Version         Repository      Size =============================================================================Installing:
 llvm-toolset-7-clang         x86_64   5.0.1-4.el7     centos-sclo-rh   545 k Installing for dependencies:
 audit-libs-python            x86_64   2.8.4-4.el7     base              76 k
 checkpolicy                  x86_64   2.5-8.el7       base             295 k
 devtoolset-7-binutils        x86_64   2.28-11.el7     centos-sclo-rh   5.3 M
 devtoolset-7-gcc             x86_64   7.3.1-5.15.el7  centos-sclo-rh    29 M
 devtoolset-7-gcc-c++         x86_64   7.3.1-5.15.el7  centos-sclo-rh    11 M
 devtoolset-7-libstdc++-devel x86_64   7.3.1-5.15.el7  centos-sclo-rh   2.6 M
 devtoolset-7-runtime         x86_64   7.1-4.el7       centos-sclo-rh    20 k
 libcgroup                    x86_64   0.41-20.el7     base              66 k
 libsemanage-python           x86_64   2.5-14.el7      base             113 k
 llvm-toolset-7-clang-libs    x86_64   5.0.1-4.el7     centos-sclo-rh    13 M
 llvm-toolset-7-compiler-rt   x86_64   5.0.1-2.el7     centos-sclo-rh   1.7 M
 llvm-toolset-7-libomp        x86_64   5.0.1-2.el7     centos-sclo-rh   246 k
 llvm-toolset-7-llvm-libs     x86_64   5.0.1-8.el7     centos-sclo-rh    13 M
 llvm-toolset-7-runtime       x86_64   5.0.1-4.el7     centos-sclo-rh   1.1 M
 policycoreutils-python       x86_64   2.5-29.el7_6.1  updates          456 k
 python-IPy                   noarch   0.75-6.el7      base              32 k
 scl-utils                    x86_64   20130529-19.el7 base              24 k
 setools-libs                 x86_64   3.3.8-4.el7     base             620 k Transaction Summary =============================================================================Install  1 Package (+18 Dependent packages)
Total download size: 80 M
Installed size: 261 M
Downloading packages:
(1/19): audit-libs-python-2.8.4-4.el7.x86_64.rpm           |  76 kB  00:00:00 (2/19): checkpolicy-2.5-8.el7.x86_64.rpm                   | 295 kB  00:00:00 warning: /var/cache/yum/x86_64/7/centos-sclo-rh/packages/devtoolset-7-
binutils-2.28-11.el7.x86_64.rpm: Header V4 RSA/SHA1 Signature, key ID
f2ee9d55: NOKEY
Public key for devtoolset-7-binutils-2.28-11.el7.x86_64.rpm is not installed (3/19): devtoolset-7-binutils-2.28-11.el7.x86_64.rpm       | 5.3 MB  00:00:04 (4/19): devtoolset-7-gcc-c++-7.3.1-5.15.el7.x86_64.rpm     |  11 MB  00:00:04 (5/19): devtoolset-7-runtime-7.1-4.el7.x86_64.rpm          |  20 kB  00:00:00 (6/19): llvm-toolset-7-clang-5.0.1-4.el7.x86_64.rpm        | 545 kB  00:00:00 (7/19): devtoolset-7-libstdc++-devel-7.3.1-5.15.el7.x86_64.rpm
| 2.6 MB  00:00:01
(8/19): libsemanage-python-2.5-14.el7.x86_64.rpm           | 113 kB  00:00:01 (9/19): libcgroup-0.41-20.el7.x86_64.rpm                   |  66 kB  00:00:01 (10/19): llvm-toolset-7-compiler-rt-5.0.1-2.el7.x86_64.rpm | 1.7 MB  00:00:00 (11/19): llvm-toolset-7-libomp-5.0.1-2.el7.x86_64.rpm      | 246 kB  00:00:00 (12/19): llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64.rpm  |  13 MB  00:00:02 (13/19): llvm-toolset-7-runtime-5.0.1-4.el7.x86_64.rpm     | 1.1 MB  00:00:00 (14/19): python-IPy-0.75-6.el7.noarch.rpm                  |  32 kB  00:00:00 (15/19): scl-utils-20130529-19.el7.x86_64.rpm              |  24 kB  00:00:00 (16/19): policycoreutils-python-2.5-29.el7_6.1.x86_64.rpm  | 456 kB  00:00:00 (17/19): devtoolset-7-gcc-7.3.1-5.15.el7.x86_64.rpm        |  29 MB  00:00:10 (18/19): llvm-toolset-7-llvm-libs-5.0.1-8.el7.x86_64.rpm   |  13 MB  00:00:03 (19/19): setools-libs-3.3.8-4.el7.x86_64.rpm               | 620 kB  00:00:02 -----------------------------------------------------------------------------Total                                             7.4 MB/s |  80 MB  00:00:10 Retrieving key from file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-SIG-SCLo Importing GPG key 0xF2EE9D55:
 Userid     : "CentOS SoftwareCollections SIG (https://wiki.centos.org/SpecialInterestGroup/SCLo) <security@centos.org>"
 Fingerprint: c4db d535 b1fb ba14 f8ba 64a8 4eb8 4e71 f2ee 9d55
 Package    : centos-release-scl-rh-2-3.el7.centos.noarch (@extras)
 From       : /etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-SIG-SCLo
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : scl-utils-20130529-19.el7.x86_64                          1/19
  Installing : llvm-toolset-7-runtime-5.0.1-4.el7.x86_64                 2/19
  Installing : llvm-toolset-7-llvm-libs-5.0.1-8.el7.x86_64               3/19
  Installing : llvm-toolset-7-libomp-5.0.1-2.el7.x86_64                  4/19
  Installing : llvm-toolset-7-compiler-rt-5.0.1-2.el7.x86_64             5/19
  Installing : setools-libs-3.3.8-4.el7.x86_64                           6/19
  Installing : checkpolicy-2.5-8.el7.x86_64                              7/19
  Installing : python-IPy-0.75-6.el7.noarch                              8/19
  Installing : libsemanage-python-2.5-14.el7.x86_64                      9/19
  Installing : libcgroup-0.41-20.el7.x86_64                             10/19
  Installing : audit-libs-python-2.8.4-4.el7.x86_64                     11/19
  Installing : policycoreutils-python-2.5-29.el7_6.1.x86_64             12/19
  Installing : devtoolset-7-runtime-7.1-4.el7.x86_64                    13/19
  Installing : devtoolset-7-libstdc++-devel-7.3.1-5.15.el7.x86_64       14/19
  Installing : devtoolset-7-binutils-2.28-11.el7.x86_64                 15/19
  Installing : devtoolset-7-gcc-7.3.1-5.15.el7.x86_64                   16/19
  Installing : devtoolset-7-gcc-c++-7.3.1-5.15.el7.x86_64               17/19
  Installing : llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64             18/19
  Installing : llvm-toolset-7-clang-5.0.1-4.el7.x86_64                  19/19
  Verifying  : policycoreutils-python-2.5-29.el7_6.1.x86_64              1/19
  Verifying  : audit-libs-python-2.8.4-4.el7.x86_64                      2/19
  Verifying  : llvm-toolset-7-clang-libs-5.0.1-4.el7.x86_64              3/19
  Verifying  : devtoolset-7-libstdc++-devel-7.3.1-5.15.el7.x86_64        4/19
  Verifying  : scl-utils-20130529-19.el7.x86_64                          5/19
  Verifying  : llvm-toolset-7-runtime-5.0.1-4.el7.x86_64                 6/19
  Verifying  : llvm-toolset-7-clang-5.0.1-4.el7.x86_64                   7/19
  Verifying  : libcgroup-0.41-20.el7.x86_64                              8/19
  Verifying  : llvm-toolset-7-libomp-5.0.1-2.el7.x86_64                  9/19
  Verifying  : libsemanage-python-2.5-14.el7.x86_64                     10/19
  Verifying  : devtoolset-7-gcc-7.3.1-5.15.el7.x86_64                   11/19
  Verifying  : devtoolset-7-binutils-2.28-11.el7.x86_64                 12/19
  Verifying  : llvm-toolset-7-llvm-libs-5.0.1-8.el7.x86_64              13/19
  Verifying  : python-IPy-0.75-6.el7.noarch                             14/19
  Verifying  : devtoolset-7-runtime-7.1-4.el7.x86_64                    15/19
  Verifying  : checkpolicy-2.5-8.el7.x86_64                             16/19
  Verifying  : llvm-toolset-7-compiler-rt-5.0.1-2.el7.x86_64            17/19
  Verifying  : setools-libs-3.3.8-4.el7.x86_64                          18/19
  Verifying  : devtoolset-7-gcc-c++-7.3.1-5.15.el7.x86_64               19/19 Installed:
  llvm-toolset-7-clang.x86_64 0:5.0.1-4.el7
Dependency Installed:
  audit-libs-python.x86_64 0:2.8.4-4.el7                 checkpolicy.x86_64 0:2.5-8.el7
  devtoolset-7-binutils.x86_64 0:2.28-11.el7             devtoolset-7-gcc.x86_64 0:7.3.1-5.15.el7
  devtoolset-7-gcc-c++.x86_64 0:7.3.1-5.15.el7           devtoolset-7-libstdc++-devel.x86_64 0:7.3.1-5.15.el7
  devtoolset-7-runtime.x86_64 0:7.1-4.el7                libcgroup.x86_64 0:0.41-20.el7
  libsemanage-python.x86_64 0:2.5-14.el7                 llvm-toolset-7-clang-libs.x86_64 0:5.0.1-4.el7
  llvm-toolset-7-compiler-rt.x86_64 0:5.0.1-2.el7        llvm-toolset-7-libomp.x86_64 0:5.0.1-2.el7
  llvm-toolset-7-llvm-libs.x86_64 0:5.0.1-8.el7          llvm-toolset-7-runtime.x86_64 0:5.0.1-4.el7
  policycoreutils-python.x86_64 0:2.5-29.el7_6.1         python-IPy.noarch 0:0.75-6.el7
  scl-utils.x86_64 0:20130529-19.el7                     setools-libs.x86_64 0:3.3.8-4.el7
Complete!
[root@centos7 ~]# yum -y install epel-release
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
 * base: centos.mirrors.tds.net
 * centos-sclo-rh: mirror.genesisadaptive.com
 * centos-sclo-sclo: mirror.atlanticmetro.net
 * extras: mirror.team-cymru.com
 * updates: mirror.sesp.northwestern.edu
1425 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package epel-release.noarch 0:7-11 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package             Arch     Version              Repository            Size =============================================================================Installing:
 epel-release        noarch   7-11                 extras                15 k Transaction Summary =============================================================================Install  1 Package
Total download size: 15 k
Installed size: 24 k
Downloading packages:
epel-release-7-11.noarch.rpm                               |  15 kB  00:00:00 Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : epel-release-7-11.noarch                                   1/1
  Verifying  : epel-release-7-11.noarch                                   1/1 Installed:
  epel-release.noarch 0:7-11
Complete!
[root@centos7 ~]# yum -y install llvm5.0
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
epel/x86_64/metalink                                       |  12 kB  00:00:00
 * base: centos.mirrors.tds.net
 * centos-sclo-rh: mirror.trouble-free.net
 * centos-sclo-sclo: mirror.jaleco.com
 * epel: mirror.compevo.com
 * extras: mirror.team-cymru.com
 * updates: mirrors.gigenet.com
epel                                                       | 5.3 kB  00:00:00 (1/3): epel/x86_64/group_gz                                |  88 kB  00:00:00 (2/3): epel/x86_64/updateinfo                              | 1.0 MB  00:00:00 (3/3): epel/x86_64/primary_db                              | 6.7 MB  00:00:01 1447 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package llvm5.0.x86_64 0:5.0.1-7.el7 will be installed
--> Processing Dependency: llvm5.0-libs(x86-64) = 5.0.1-7.el7 for package: llvm5.0-5.0.1-7.el7.x86_64
--> Running transaction check
---> Package llvm5.0-libs.x86_64 0:5.0.1-7.el7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package             Arch     Version              Repository           Size =============================================================================Installing:
 llvm5.0             x86_64   5.0.1-7.el7          epel                 2.6 M Installing for dependencies:
 llvm5.0-libs        x86_64   5.0.1-7.el7          epel                  13 M Transaction Summary =============================================================================Install  1 Package (+1 Dependent package)
Total download size: 16 M
Installed size: 57 M
Downloading packages:
warning: /var/cache/yum/x86_64/7/epel/packages/llvm5.0-5.0.1-
7.el7.x86_64.rpm: Header V3 RSA/SHA256 Signature, key ID 352c64e5: NOKEY Public key for llvm5.0-5.0.1-7.el7.x86_64.rpm is not installed
(1/2): llvm5.0-5.0.1-7.el7.x86_64.rpm                      | 2.6 MB  00:00:00 (2/2): llvm5.0-libs-5.0.1-7.el7.x86_64.rpm                 |  13 MB  00:00:03 -----------------------------------------------------------------------------Total                                             4.4 MB/s |  16 MB  00:00:03 Retrieving key from file:///etc/pki/rpm-gpg/RPM-GPG-KEY-EPEL-7
Importing GPG key 0x352C64E5:
 Userid     : "Fedora EPEL (7) <epel@fedoraproject.org>"
 Fingerprint: 91e9 7d7c 4a5e 96f1 7f3e 888f 6a2f aea2 352c 64e5
 Package    : epel-release-7-11.noarch (@extras)
 From       : /etc/pki/rpm-gpg/RPM-GPG-KEY-EPEL-7
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : llvm5.0-libs-5.0.1-7.el7.x86_64                            1/2
  Installing : llvm5.0-5.0.1-7.el7.x86_64                                 2/2
  Verifying  : llvm5.0-5.0.1-7.el7.x86_64                                 1/2
  Verifying  : llvm5.0-libs-5.0.1-7.el7.x86_64                            2/2 Installed:
  llvm5.0.x86_64 0:5.0.1-7.el7
Dependency Installed:
  llvm5.0-libs.x86_64 0:5.0.1-7.el7
Complete!
[root@centos7 ~]# yum -y install gcc
Loaded plugins: fastestmirror, langpacks, priorities
Loading mirror speeds from cached hostfile
 * base: repos-va.psychz.net
 * centos-sclo-rh: repos-va.psychz.net
 * centos-sclo-sclo: repos-va.psychz.net
 * epel: mirror.cogentco.com
 * extras: mirror.vcu.edu
 * updates: repos-va.psychz.net
1531 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package gcc.x86_64 0:4.8.5-36.el7_6.2 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package      Arch          Version               Repository            Size =============================================================================Installing:
 gcc          x86_64        4.8.5-36.el7_6.2      updates                16 M Transaction Summary =============================================================================Install  1 Package
Total download size: 16 M
Installed size: 37 M
Downloading packages:
gcc-4.8.5-36.el7_6.2.x86_64.rpm                            |  16 MB   00:00 Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : gcc-4.8.5-36.el7_6.2.x86_64                                1/1
  Verifying  : gcc-4.8.5-36.el7_6.2.x86_64                                1/1 Installed:
  gcc.x86_64 0:4.8.5-36.el7_6.2
Complete!
curl -L https://codeload.github.com/pgaudit/set_user/tar.gz/REL1_6_2 > set_user-1.6.2.tgz
  % Total  % Received % Xferd  Average Speed   Time    Time     Time  Current
                               Dload  Upload   Total   Spent    Left  Speed 100 14916  0 14916    0     0  57215      0 --:--:-- --:--:-- --:--:--  184k
tar xf set_user-1.6.2.tgz
cd set_user-REL1_6_2
export PATH=/usr/pgsql-11/bin:$PATH
[root@centos7 set_user-REL1_6_2]# make USE_PGXS=1 install
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -O2 -g -pipe -Wall -Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector-strong --param=ssp-buffer-size=4 -grecord-gcc-switches -m64 -mtune=generic -fPIC -I. -I./ -I/usr/pgsql-11/include/server -I/usr/pgsql-11/include/internal  -D_GNU_SOURCE -I/usr/include/libxml2  -I/usr/include  -c -o set_user.o set_user.c
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -O2 -g -pipe -Wall -Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector-strong --param=ssp-buffer-size=4 -grecord-gcc-switches -m64 -mtune=generic -fPIC -L/usr/pgsql-11/lib -Wl,--as-needed -L/usr/lib64/llvm5.0/lib  -L/usr/lib64 -Wl,--as-needed -Wl,-rpath,'/usr/pgsql-11/lib',--enable-new-dtags -lm  -shared -o set_user.so set_user.o
/opt/rh/llvm-toolset-7/root/usr/bin/clang -Wno-ignored-attributes -fno-strict-aliasing -fwrapv -O2  -I. -I./ -I/usr/pgsql-11/include/server -I/usr/pgsql-11/include/internal  -D_GNU_SOURCE -I/usr/include/libxml2  -I/usr/include -flto=thin -emit-llvm -c -o set_user.bc set_user.c /usr/bin/mkdir -p '/usr/pgsql-11/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-11/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-11/lib'
/usr/bin/install -c -m 644 "set_user.h" /usr/pgsql-11/include /usr/bin/install -c -m 644 .//set_user.control '/usr/pgsql-11/share/extension/'
/usr/bin/install -c -m 644 .//set_user--1.6.sql .//set_user--1.5--1.6.sql .//set_user--1.4--1.5.sql .//set_user--1.1--1.4.sql .//set_user--1.0--1.1.sql '/usr/pgsql-11/share/extension/'
/usr/bin/install -c -m 755  set_user.so '/usr/pgsql-11/lib/'
/usr/bin/mkdir -p '/usr/pgsql-11/lib/bitcode/set_user'
/usr/bin/mkdir -p '/usr/pgsql-11/lib/bitcode'/set_user/
/usr/bin/install -c -m 644 set_user.bc '/usr/pgsql-11/lib/bitcode'/set_user/./
cd '/usr/pgsql-11/lib/bitcode' && /usr/lib64/llvm5.0/bin/llvm-lto -thinlto -thinlto-action=thinlink -o set_user.index.bc set_user/set_user.bc

whoami
root
vi ~postgres/11/data/postgresql.conf
load set_user libs before anything else
shared_preload_libraries = 'set_user, other_libs'
[root@centos7 ~]# systemctl restart postgresql-11
[root@centos7 ~]# systemctl status postgresql-11|grep 'ago$'
   Active: active (running) since Thu 2019-05-30 15:13:02 EDT; 1s ago

whoami
psql
psql -U doug -d postgres
postgres=> select set_user('postgres');
ERROR:  switching to superuser not allowed
HINT:  Use 'set_user_u' to escalate.
postgres=> select set_user_u('postgres');
 set_user_u
------------
 OK
(1 row)
postgres=# select current_user, session_user;
 current_user | session_user
--------------+--------------
 postgres     | doug
(1 row)
postgres=# select reset_user();
 reset_user
------------
 OK
(1 row)
postgres=> select current_user, session_user;
 current_user | session_user
--------------+--------------
 doug         | doug
(1 row)

psql
psql: FATAL:  role "postgres" is not permitted to log in
psql -U doug -d postgres
psql (11.3)

postgres=# DROP VIEW IF EXISTS roletree;
NOTICE:  view "roletree" does not exist, skipping
DROP VIEW
postgres=# CREATE OR REPLACE VIEW roletree AS
WITH RECURSIVE
roltree AS (
postgres(#   SELECT u.rolname AS rolname,
postgres(#          u.oid AS roloid,
postgres(#          u.rolcanlogin,
postgres(#          u.rolsuper,
postgres(#          '{}'::name[] AS rolparents,
postgres(#          NULL::oid AS parent_roloid,
postgres(#          NULL::name AS parent_rolname
postgres(#   FROM pg_catalog.pg_authid u
postgres(#   LEFT JOIN pg_catalog.pg_auth_members m on u.oid = m.member postgres(#   LEFT JOIN pg_catalog.pg_authid g on m.roleid = g.oid
postgres(#   WHERE g.oid IS NULL
postgres(#   UNION ALL
postgres(#   SELECT u.rolname AS rolname,
postgres(#          u.oid AS roloid,
postgres(#          u.rolcanlogin,
postgres(#          u.rolsuper,
postgres(#          t.rolparents || g.rolname AS rolparents,
postgres(#          g.oid AS parent_roloid,
postgres(#          g.rolname AS parent_rolname
postgres(#   FROM pg_catalog.pg_authid u
postgres(#   JOIN pg_catalog.pg_auth_members m on u.oid = m.member postgres(#   JOIN pg_catalog.pg_authid g on m.roleid = g.oid
postgres(#   JOIN roltree t on t.roloid = g.oid
postgres(# )
SELECT
r.rolname,
r.roloid,
r.rolcanlogin,
r.rolsuper,
r.rolparents
FROM roltree r
ORDER BY 1;
CREATE VIEW
postgres=# SELECT
ro.rolname,
ro.roloid,
ro.rolcanlogin,
ro.rolsuper,
ro.rolparents
FROM roletree ro
WHERE (ro.rolcanlogin AND ro.rolsuper)
OR
(
postgres(#     ro.rolcanlogin AND EXISTS
postgres(#     (
postgres(#       SELECT TRUE FROM roletree ri
postgres(#       WHERE ri.rolname = ANY (ro.rolparents)
postgres(#       AND ri.rolsuper
postgres(#     )
postgres(# );
 rolname | roloid | rolcanlogin | rolsuper | rolparents
---------+--------+-------------+----------+------------
(0 rows)
:
CIS_COMMANDS

setting 5.1 all review 'Ensure login via "local" UNIX Domain Socket is configured correctly (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
psql -c "CREATE ROLE user1 WITH LOGIN;"
CREATE ROLE

su - user1
whoami
user1
psql -d postgres
psql (11.3)
Type "help" for help.
postgres=>

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer

allow postgres user logins locally via UNIX socket
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer
allow all local users via UNIX socket
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
allow all local users, via UNIX socket, only if they are connecting to a db named the same as their username
e.g. if user 'bob' is connecting to a db named 'bob'
TYPE  DATABASE        USER                                    METHOD
local   samerole        all                                     peer
allow only local users, via UNIX socket, who are members of the 'rw' role in the db
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             +rw                                     peer
:
CIS_COMMANDS

setting 5.2 all review 'Ensure login via "host" TCP/IP Socket is configured correctly (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
TYPE    DATABASE           USER            ADDRESS           METHOD hostssl    all             postgres         0.0.0.0/0          scram-sha-256 hostnossl  all             postgres         0.0.0.0/0          reject

allow 'postgres' user only from 'localhost/loopback' connections
and only if you know the password
TYPE    DATABASE        USER            ADDRESS               METHOD
host      all             postgres        127.0.0.1/32          scram-sha-256
allow users to connect remotely only to the database named after them,
with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS               METHOD
host      samerole        all             0.0.0.0/0             scram-sha-256
allow only those users who are a member of the 'rw' role to connect
only to the database named after them, with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS               METHOD
host      samerole        +rw             0.0.0.0/0             scram-sha-256
:
CIS_COMMANDS

setting 6.7 all review 'Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
yum -y install dracut-fips
Loaded plugins: fastestmirror
Loading mirror speeds from cached hostfile
[snip]
Resolving Dependencies
--> Running transaction check
---> Package dracut-fips.x86_64 0:033-554.el7 will be installed
--> Processing Dependency: hmaccalc for package: dracut-fips-033-554.el7.x86_64
--> Running transaction check
---> Package hmaccalc.x86_64 0:0.9.13-4.el7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved
 Package                      Arch                    Version Repository             Size
Installing:
 dracut-fips                  x86_64                  033-554.el7
base                   61 k
Installing for dependencies:
 hmaccalc                     x86_64                  0.9.13-4.el7 base                   26 k
Transaction Summary
Install  1 Package (+1 Dependent package)
Total download size: 87 k
Installed size: 107 k
Downloading packages:
[snip]
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : hmaccalc-0.9.13-4.el7.x86_64
1/2
  Installing : dracut-fips-033-554.el7.x86_64
2/2
  Verifying  : hmaccalc-0.9.13-4.el7.x86_64
1/2
  Verifying  : dracut-fips-033-554.el7.x86_64
2/2
Installed:
  dracut-fips.x86_64 0:033-554.el7
Dependency Installed:
  hmaccalc.x86_64 0:0.9.13-4.el7
Complete!

dracut -f

# If booting from BIOS
grub2-mkconfig -o /boot/grub2/grub.cfg
# If booting from EFI
grub2-mkconfig -o /boot/efi/EFI/centos/grub.cfg
:
CIS_COMMANDS

setting 6.8 all review 'Ensure SSL is enabled and configured correctly (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
whoami
postgres
# create new certificate and enter details at prompts
openssl req -new -text -out server.req
Generating a 2048 bit RSA private key
.....................+++ ..................................................................+++ writing new private key to 'privkey.pem'
Enter PEM pass phrase:
Verifying - Enter PEM pass phrase:
-----
You are about to be asked to enter information that will be incorporated into your certificate request.
What you are about to enter is what is called a Distinguished Name or a DN. There are quite a few fields but you can leave some blank
For some fields there will be a default value,
If you enter '.', the field will be left blank.
-----
Country Name (2 letter code) [XX]:US
State or Province Name (full name) []:Ohio
Locality Name (eg, city) [Default City]:Columbus
Organization Name (eg, company) [Default Company Ltd]:Me Inc
Organizational Unit Name (eg, section) []:IT
Common Name (eg, your name or your server's hostname) []:my.me.inc
Email Address []:me@meinc.com
Please enter the following 'extra' attributes
to be sent with your certificate request
A challenge password []:
An optional company name []:
# remove passphrase (required for automatic server start up)
openssl rsa -in privkey.pem -out server.key && rm privkey.pem
Enter pass phrase for privkey.pem:
writing RSA key
# modify certificate to self signed, generate .key and .crt files
openssl req -x509 -in server.req -text -key server.key -out server.crt
# copy .key and .crt files to appropriate location, here default $PGDATA
cp server.key server.crt $PGDATA
# restrict file mode for server.key
chmod og-rwx server.key

(change requires restart)
ssl = on
allowed SSL ciphers
ssl_ciphers = 'HIGH:MEDIUM:+3DES:!aNULL'
(change requires restart)
ssl_cert_file = 'server.crt'
(change requires restart)
ssl_key_file = 'server.key'
password_encryption =  scram-sha-256
:
CIS_COMMANDS

setting 7.1 all review 'Ensure a replication-only user is created and used for streaming replication (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
note that 'replication' in the 2nd column is required and is a special
keyword, not a real database
hostssl replication     replication_user       0.0.0.0/0               md5
:
CIS_COMMANDS

setting 7.2 all review 'Ensure base backups are configured and functional (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
postgres
pg_basebackup -h name_or_IP_of_master \
-p 5432 \
-U replication_user \
-D ~postgres/11/data \
-P -v -R -Xs \
:
CIS_COMMANDS

setting 8.3 all review 'Ensure the backup and restore tool, '\''pgBackRest'\'', is installed and configured (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
whoami
root
yum -y install pgbackrest
Loaded plugins: fastestmirror, priorities
Loading mirror speeds from cached hostfile
epel/x86_64/metalink                                       |  18 kB  00:00:00
 * base: mirror.cisp.com
 * centos-sclo-rh: mirror.cc.columbia.edu
 * centos-sclo-sclo: mirror.cisp.com
 * epel: mirror.umd.edu
 * extras: mirror.cisp.com
 * updates: mirror.cisp.com
base                                                       | 3.6 kB  00:00:00 centos-sclo-rh                                             | 3.0 kB  00:00:00 centos-sclo-sclo                                           | 2.9 kB  00:00:00 epel                                                       | 5.3 kB  00:00:00 extras                                                     | 3.4 kB  00:00:00 pgdg10                                                     | 3.6 kB  00:00:00 pgdg11                                                     | 3.6 kB  00:00:00 pgdg94                                                     | 3.6 kB  00:00:00 pgdg95                                                     | 3.6 kB  00:00:00 pgdg96                                                     | 3.6 kB  00:00:00 updates                                                    | 3.4 kB  00:00:00 (1/7): epel/x86_64/updateinfo                              | 977 kB  00:00:00 (2/7): pgdg11/7/x86_64/primary_db                          | 185 kB  00:00:00 (3/7): pgdg96/7/x86_64/primary_db                          | 248 kB  00:00:00 (4/7): pgdg94/7/x86_64/primary_db                          | 258 kB  00:00:00 (5/7): pgdg10/7/x86_64/primary_db                          | 230 kB  00:00:01 (6/7): pgdg95/7/x86_64/primary_db                          | 247 kB  00:00:01 (7/7): epel/x86_64/primary_db                              | 6.7 MB  00:00:02 1467 packages excluded due to repository priority protections
Resolving Dependencies
--> Running transaction check
---> Package pgbackrest.x86_64 0:2.14-1.rhel7 will be installed
--> Processing Dependency: perl-XML-LibXML for package: pgbackrest-2.14-1.rhel7.x86_64
--> Processing Dependency: perl-JSON-PP for package: pgbackrest-2.14-1.rhel7.x86_64
--> Processing Dependency: perl-IO-Socket-SSL for package: pgbackrest-2.14-1.rhel7.x86_64
--> Processing Dependency: perl-Digest-SHA for package: pgbackrest-2.14-1.rhel7.x86_64
--> Processing Dependency: perl-DBD-Pg for package: pgbackrest-2.14-1.rhel7.x86_64
--> Running transaction check
---> Package perl-DBD-Pg.x86_64 0:2.19.3-4.el7 will be installed
--> Processing Dependency: perl(DBI) >= 1.52 for package: perl-DBD-Pg-2.19.3-4.el7.x86_64
--> Processing Dependency: perl(version) for package: perl-DBD-Pg-2.19.3-4.el7.x86_64
---> Package perl-Digest-SHA.x86_64 1:5.85-4.el7 will be installed
--> Processing Dependency: perl(Digest::base) for package: 1:perl-Digest-SHA-5.85-4.el7.x86_64
---> Package perl-IO-Socket-SSL.noarch 0:1.94-7.el7 will be installed
--> Processing Dependency: perl-Net-SSLeay >= 1.55-5 for package: perl-IO-Socket-SSL-1.94-7.el7.noarch
--> Processing Dependency: perl(Net::SSLeay) >= 1.21 for package: perl-IO-Socket-SSL-1.94-7.el7.noarch
--> Processing Dependency: perl(IO::Socket::IP) >= 0.20 for package: perl-IO-Socket-SSL-1.94-7.el7.noarch
--> Processing Dependency: perl(Net::SSLeay) for package: perl-IO-Socket-SSL-1.94-7.el7.noarch
--> Processing Dependency: perl(Net::LibIDN) for package: perl-IO-Socket-SSL-1.94-7.el7.noarch
--> Processing Dependency: perl(Mozilla::CA) for package: perl-IO-Socket-SSL-1.94-7.el7.noarch
---> Package perl-JSON-PP.noarch 0:2.27202-2.el7 will be installed
--> Processing Dependency: perl(Data::Dumper) for package: perl-JSON-PP-2.27202-2.el7.noarch
---> Package perl-XML-LibXML.x86_64 1:2.0018-5.el7 will be installed
--> Processing Dependency: perl(XML::SAX::Exception) for package: 1:perl-XML-LibXML-2.0018-5.el7.x86_64
--> Processing Dependency: perl(XML::SAX::DocumentLocator) for package: 1:perl-XML-LibXML-2.0018-5.el7.x86_64
--> Processing Dependency: perl(XML::SAX::Base) for package: 1:perl-XML-LibXML-2.0018-5.el7.x86_64
--> Processing Dependency: perl(XML::NamespaceSupport) for package: 1:perl-XML-LibXML-2.0018-5.el7.x86_64
--> Running transaction check
---> Package perl-DBI.x86_64 0:1.627-4.el7 will be installed
--> Processing Dependency: perl(RPC::PlServer) >= 0.2001 for package: perl-DBI-1.627-4.el7.x86_64
--> Processing Dependency: perl(RPC::PlClient) >= 0.2000 for package: perl-DBI-1.627-4.el7.x86_64
---> Package perl-Data-Dumper.x86_64 0:2.145-3.el7 will be installed
---> Package perl-Digest.noarch 0:1.17-245.el7 will be installed
---> Package perl-IO-Socket-IP.noarch 0:0.21-5.el7 will be installed
---> Package perl-Mozilla-CA.noarch 0:20130114-5.el7 will be installed
---> Package perl-Net-LibIDN.x86_64 0:0.12-15.el7 will be installed
---> Package perl-Net-SSLeay.x86_64 0:1.55-6.el7 will be installed
---> Package perl-XML-NamespaceSupport.noarch 0:1.11-10.el7 will be installed
---> Package perl-XML-SAX.noarch 0:0.99-9.el7 will be installed
--> Processing Dependency: perl(LWP::UserAgent) for package: perl-XML-SAX-0.99-9.el7.noarch
---> Package perl-XML-SAX-Base.noarch 0:1.08-7.el7 will be installed
---> Package perl-version.x86_64 3:0.99.07-3.el7 will be installed
--> Running transaction check
---> Package perl-PlRPC.noarch 0:0.2020-14.el7 will be installed
--> Processing Dependency: perl(Net::Daemon) >= 0.13 for package: perl-PlRPC-0.2020-14.el7.noarch
--> Processing Dependency: perl(Net::Daemon::Test) for package: perl-PlRPC-0.2020-14.el7.noarch
--> Processing Dependency: perl(Net::Daemon::Log) for package: perl-PlRPC-0.2020-14.el7.noarch
--> Processing Dependency: perl(Compress::Zlib) for package: perl-PlRPC-0.2020-14.el7.noarch
---> Package perl-libwww-perl.noarch 0:6.05-2.el7 will be installed
--> Processing Dependency: perl(WWW::RobotRules) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(URI) >= 1.10 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(Net::HTTP) >= 6.04 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(LWP::MediaTypes) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Status) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Response) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Request::Common) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Request) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Negotiate) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Date) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Daemon) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTTP::Cookies) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(File::Listing) >= 6 for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(URI::Heuristic) for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(URI::Escape) for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTML::HeadParser) for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(HTML::Entities) for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(Encode::Locale) for package: perl-libwww-perl-6.05-2.el7.noarch
--> Processing Dependency: perl(Digest::MD5) for package: perl-libwww-perl-6.05-2.el7.noarch
--> Running transaction check
---> Package perl-Digest-MD5.x86_64 0:2.52-3.el7 will be installed
---> Package perl-Encode-Locale.noarch 0:1.03-5.el7 will be installed
---> Package perl-File-Listing.noarch 0:6.04-7.el7 will be installed
---> Package perl-HTML-Parser.x86_64 0:3.71-4.el7 will be installed
--> Processing Dependency: perl(HTML::Tagset) >= 3 for package: perl-HTML-Parser-3.71-4.el7.x86_64
---> Package perl-HTTP-Cookies.noarch 0:6.01-5.el7 will be installed
---> Package perl-HTTP-Daemon.noarch 0:6.01-8.el7 will be installed
---> Package perl-HTTP-Date.noarch 0:6.02-8.el7 will be installed
--> Processing Dependency: perl(Time::Zone) for package: perl-HTTP-Date-6.02-8.el7.noarch
---> Package perl-HTTP-Message.noarch 0:6.06-6.el7 will be installed
--> Processing Dependency: perl(IO::HTML) for package: perl-HTTP-Message-6.06-6.el7.noarch
--> Processing Dependency: perl(Compress::Raw::Zlib) for package: perl-HTTP-Message-6.06-6.el7.noarch
---> Package perl-HTTP-Negotiate.noarch 0:6.01-5.el7 will be installed
---> Package perl-IO-Compress.noarch 0:2.061-2.el7 will be installed
--> Processing Dependency: perl(Compress::Raw::Bzip2) >= 2.061 for package: perl-IO-Compress-2.061-2.el7.noarch
---> Package perl-LWP-MediaTypes.noarch 0:6.02-2.el7 will be installed
--> Processing Dependency: mailcap for package: perl-LWP-MediaTypes-6.02-2.el7.noarch
---> Package perl-Net-Daemon.noarch 0:0.48-5.el7 will be installed
---> Package perl-Net-HTTP.noarch 0:6.06-2.el7 will be installed
---> Package perl-URI.noarch 0:1.60-9.el7 will be installed
--> Processing Dependency: perl(Business::ISBN) for package: perl-URI-1.60-9.el7.noarch
---> Package perl-WWW-RobotRules.noarch 0:6.02-5.el7 will be installed
--> Running transaction check
---> Package mailcap.noarch 0:2.1.41-2.el7 will be installed
---> Package perl-Business-ISBN.noarch 0:2.06-2.el7 will be installed
--> Processing Dependency: perl(Business::ISBN::Data) >= 20120719.001 for
package: perl-Business-ISBN-2.06-2.el7.noarch
---> Package perl-Compress-Raw-Bzip2.x86_64 0:2.061-3.el7 will be installed
---> Package perl-Compress-Raw-Zlib.x86_64 1:2.061-4.el7 will be installed
---> Package perl-HTML-Tagset.noarch 0:3.20-15.el7 will be installed
---> Package perl-IO-HTML.noarch 0:1.00-2.el7 will be installed
---> Package perl-TimeDate.noarch 1:2.30-2.el7 will be installed
--> Running transaction check
---> Package perl-Business-ISBN-Data.noarch 0:20120719.001-2.el7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved =============================================================================
 Package                     Arch     Version             Repository     Size =============================================================================Installing:
 pgbackrest                  x86_64   2.14-1.rhel7        pgdg11        275 k Installing for dependencies:
 mailcap                     noarch   2.1.41-2.el7        base           31 k
 perl-Business-ISBN          noarch   2.06-2.el7          base           25 k
 perl-Business-ISBN-Data     noarch   20120719.001-2.el7  base           24 k
 perl-Compress-Raw-Bzip2     x86_64   2.061-3.el7         base           32 k
 perl-Compress-Raw-Zlib      x86_64   1:2.061-4.el7       base           57 k
 perl-DBD-Pg                 x86_64   2.19.3-4.el7        base          195 k
 perl-DBI                    x86_64   1.627-4.el7         base          802 k
 perl-Data-Dumper            x86_64   2.145-3.el7         base           47 k
 perl-Digest                 noarch   1.17-245.el7        base           23 k
 perl-Digest-MD5             x86_64   2.52-3.el7          base           30 k
 perl-Digest-SHA             x86_64   1:5.85-4.el7        base           58 k
 perl-Encode-Locale          noarch   1.03-5.el7          base           16 k
 perl-File-Listing           noarch   6.04-7.el7          base           13 k
 perl-HTML-Parser            x86_64   3.71-4.el7          base          115 k
 perl-HTML-Tagset            noarch   3.20-15.el7         base           18 k
 perl-HTTP-Cookies           noarch   6.01-5.el7          base           26 k
 perl-HTTP-Daemon            noarch   6.01-8.el7          base           21 k
 perl-HTTP-Date              noarch   6.02-8.el7          base           14 k
 perl-HTTP-Message           noarch   6.06-6.el7          base           82 k
 perl-HTTP-Negotiate         noarch   6.01-5.el7          base           17 k
 perl-IO-Compress            noarch   2.061-2.el7         base          260 k
 perl-IO-HTML                noarch   1.00-2.el7          base           23 k
 perl-IO-Socket-IP           noarch   0.21-5.el7          base           36 k
 perl-IO-Socket-SSL          noarch   1.94-7.el7          base          115 k
 perl-JSON-PP                noarch   2.27202-2.el7       base           55 k
 perl-LWP-MediaTypes         noarch   6.02-2.el7          base           24 k
 perl-Mozilla-CA             noarch   20130114-5.el7      base           11 k
 perl-Net-Daemon             noarch   0.48-5.el7          base           51 k
 perl-Net-HTTP               noarch   6.06-2.el7          base           29 k
 perl-Net-LibIDN             x86_64   0.12-15.el7         base           28 k
 perl-Net-SSLeay             x86_64   1.55-6.el7          base          285 k
 perl-PlRPC                  noarch   0.2020-14.el7       base           36 k
 perl-TimeDate               noarch   1:2.30-2.el7        base           52 k
 perl-URI                    noarch   1.60-9.el7          base          106 k
 perl-WWW-RobotRules         noarch   6.02-5.el7          base           18 k
 perl-XML-LibXML             x86_64   1:2.0018-5.el7      base          373 k
 perl-XML-NamespaceSupport   noarch   1.11-10.el7         base           18 k
 perl-XML-SAX                noarch   0.99-9.el7          base           63 k
 perl-XML-SAX-Base           noarch   1.08-7.el7          base           32 k
 perl-libwww-perl            noarch   6.05-2.el7          base          205 k
 perl-version                x86_64   3:0.99.07-3.el7     base           84 k Transaction Summary =============================================================================Install  1 Package (+41 Dependent packages)
Total download size: 3.7 M
Installed size: 9.5 M
Downloading packages:
(1/42): perl-Compress-Raw-Zlib-2.061-4.el7.x86_64.rpm      |  57 kB  00:00:00 (2/42): perl-Business-ISBN-Data-20120719.001-2.el7.noarch.rpm |  24 kB 00:00:00
(3/42): perl-Compress-Raw-Bzip2-2.061-3.el7.x86_64.rpm     |  32 kB  00:00:00 (4/42): perl-Data-Dumper-2.145-3.el7.x86_64.rpm            |  47 kB  00:00:00 (5/42): perl-Business-ISBN-2.06-2.el7.noarch.rpm           |  25 kB  00:00:00 (6/42): perl-Digest-1.17-245.el7.noarch.rpm                |  23 kB  00:00:00 (7/42): perl-DBD-Pg-2.19.3-4.el7.x86_64.rpm                | 195 kB  00:00:00 (8/42): perl-Encode-Locale-1.03-5.el7.noarch.rpm           |  16 kB  00:00:00 (9/42): perl-Digest-SHA-5.85-4.el7.x86_64.rpm              |  58 kB  00:00:00 (10/42): perl-Digest-MD5-2.52-3.el7.x86_64.rpm             |  30 kB  00:00:00 (11/42): perl-HTML-Tagset-3.20-15.el7.noarch.rpm           |  18 kB  00:00:00 (12/42): perl-HTML-Parser-3.71-4.el7.x86_64.rpm            | 115 kB  00:00:00 (13/42): perl-HTTP-Daemon-6.01-8.el7.noarch.rpm            |  21 kB  00:00:00 (14/42): perl-File-Listing-6.04-7.el7.noarch.rpm           |  13 kB  00:00:00 (15/42): perl-HTTP-Date-6.02-8.el7.noarch.rpm              |  14 kB  00:00:00 (16/42): perl-HTTP-Cookies-6.01-5.el7.noarch.rpm           |  26 kB  00:00:00 (17/42): perl-HTTP-Negotiate-6.01-5.el7.noarch.rpm         |  17 kB  00:00:00 (18/42): perl-IO-HTML-1.00-2.el7.noarch.rpm                |  23 kB  00:00:00 (19/42): perl-IO-Socket-IP-0.21-5.el7.noarch.rpm           |  36 kB  00:00:00 (20/42): perl-IO-Socket-SSL-1.94-7.el7.noarch.rpm          | 115 kB  00:00:00 (21/42): perl-JSON-PP-2.27202-2.el7.noarch.rpm             |  55 kB  00:00:00 (22/42): perl-HTTP-Message-6.06-6.el7.noarch.rpm           |  82 kB  00:00:00 (23/42): perl-LWP-MediaTypes-6.02-2.el7.noarch.rpm         |  24 kB  00:00:00 (24/42): perl-Net-Daemon-0.48-5.el7.noarch.rpm             |  51 kB  00:00:00 (25/42): perl-Mozilla-CA-20130114-5.el7.noarch.rpm         |  11 kB  00:00:00 (26/42): perl-Net-HTTP-6.06-2.el7.noarch.rpm               |  29 kB  00:00:00 (27/42): perl-DBI-1.627-4.el7.x86_64.rpm                   | 802 kB  00:00:00 (28/42): perl-Net-SSLeay-1.55-6.el7.x86_64.rpm             | 285 kB  00:00:00 (29/42): perl-Net-LibIDN-0.12-15.el7.x86_64.rpm            |  28 kB  00:00:00 (30/42): perl-PlRPC-0.2020-14.el7.noarch.rpm               |  36 kB  00:00:00 (31/42): perl-IO-Compress-2.061-2.el7.noarch.rpm           | 260 kB  00:00:00 (32/42): perl-URI-1.60-9.el7.noarch.rpm                    | 106 kB  00:00:00 (33/42): perl-XML-NamespaceSupport-1.11-10.el7.noarch.rpm  |  18 kB  00:00:00 (34/42): perl-WWW-RobotRules-6.02-5.el7.noarch.rpm         |  18 kB  00:00:00 (35/42): perl-XML-SAX-0.99-9.el7.noarch.rpm                |  63 kB  00:00:00 (36/42): perl-TimeDate-2.30-2.el7.noarch.rpm               |  52 kB  00:00:00 (37/42): mailcap-2.1.41-2.el7.noarch.rpm                   |  31 kB  00:00:01 (38/42): perl-XML-SAX-Base-1.08-7.el7.noarch.rpm           |  32 kB  00:00:00 (39/42): perl-version-0.99.07-3.el7.x86_64.rpm             |  84 kB  00:00:00 (40/42): perl-libwww-perl-6.05-2.el7.noarch.rpm            | 205 kB  00:00:00 (41/42): perl-XML-LibXML-2.0018-5.el7.x86_64.rpm           | 373 kB  00:00:00 (42/42): pgbackrest-2.14-1.rhel7.x86_64.rpm                | 275 kB  00:00:01 -----------------------------------------------------------------------------Total                                             1.3 MB/s | 3.7 MB  00:00:02 Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : perl-Data-Dumper-2.145-3.el7.x86_64                       1/42
  Installing : 1:perl-Compress-Raw-Zlib-2.061-4.el7.x86_64               2/42
  Installing : perl-Digest-1.17-245.el7.noarch                           3/42
  Installing : perl-XML-SAX-Base-1.08-7.el7.noarch                       4/42
  Installing : perl-IO-Socket-IP-0.21-5.el7.noarch                       5/42
  Installing : perl-Encode-Locale-1.03-5.el7.noarch                      6/42
  Installing : perl-XML-NamespaceSupport-1.11-10.el7.noarch              7/42
  Installing : perl-Digest-MD5-2.52-3.el7.x86_64                         8/42
  Installing : 1:perl-Digest-SHA-5.85-4.el7.x86_64                       9/42
  Installing : perl-JSON-PP-2.27202-2.el7.noarch                        10/42
  Installing : perl-HTML-Tagset-3.20-15.el7.noarch                      11/42
  Installing : perl-IO-HTML-1.00-2.el7.noarch                           12/42
  Installing : 1:perl-TimeDate-2.30-2.el7.noarch                        13/42
  Installing : perl-HTTP-Date-6.02-8.el7.noarch                         14/42
  Installing : perl-File-Listing-6.04-7.el7.noarch                      15/42
  Installing : perl-Business-ISBN-Data-20120719.001-2.el7.noarch        16/42
  Installing : perl-Business-ISBN-2.06-2.el7.noarch                     17/42
  Installing : perl-URI-1.60-9.el7.noarch                               18/42
  Installing : perl-WWW-RobotRules-6.02-5.el7.noarch                    19/42
  Installing : perl-Net-SSLeay-1.55-6.el7.x86_64                        20/42
  Installing : 3:perl-version-0.99.07-3.el7.x86_64                      21/42
  Installing : perl-Mozilla-CA-20130114-5.el7.noarch                    22/42
  Installing : perl-Net-Daemon-0.48-5.el7.noarch                        23/42
  Installing : perl-Compress-Raw-Bzip2-2.061-3.el7.x86_64               24/42
  Installing : perl-IO-Compress-2.061-2.el7.noarch                      25/42
  Installing : perl-PlRPC-0.2020-14.el7.noarch                          26/42
  Installing : perl-DBI-1.627-4.el7.x86_64                              27/42
  Installing : perl-DBD-Pg-2.19.3-4.el7.x86_64                          28/42
  Installing : perl-Net-LibIDN-0.12-15.el7.x86_64                       29/42
  Installing : perl-IO-Socket-SSL-1.94-7.el7.noarch                     30/42
  Installing : perl-Net-HTTP-6.06-2.el7.noarch                          31/42
  Installing : mailcap-2.1.41-2.el7.noarch                              32/42
  Installing : perl-LWP-MediaTypes-6.02-2.el7.noarch                    33/42
  Installing : perl-HTTP-Message-6.06-6.el7.noarch                      34/42
  Installing : perl-HTTP-Cookies-6.01-5.el7.noarch                      35/42
  Installing : perl-HTML-Parser-3.71-4.el7.x86_64                       36/42
  Installing : perl-HTTP-Negotiate-6.01-5.el7.noarch                    37/42
  Installing : perl-HTTP-Daemon-6.01-8.el7.noarch                       38/42
  Installing : perl-libwww-perl-6.05-2.el7.noarch                       39/42
  Installing : perl-XML-SAX-0.99-9.el7.noarch                           40/42
  Installing : 1:perl-XML-LibXML-2.0018-5.el7.x86_64                    41/42
  Installing : pgbackrest-2.14-1.rhel7.x86_64                           42/42
  Verifying  : perl-IO-Compress-2.061-2.el7.noarch                       1/42
  Verifying  : perl-Business-ISBN-2.06-2.el7.noarch                      2/42
  Verifying  : mailcap-2.1.41-2.el7.noarch                               3/42
  Verifying  : perl-HTTP-Cookies-6.01-5.el7.noarch                       4/42
  Verifying  : perl-JSON-PP-2.27202-2.el7.noarch                         5/42
  Verifying  : perl-Net-LibIDN-0.12-15.el7.x86_64                        6/42
  Verifying  : perl-Compress-Raw-Bzip2-2.061-3.el7.x86_64                7/42
  Verifying  : perl-HTML-Parser-3.71-4.el7.x86_64                        8/42
  Verifying  : perl-Net-Daemon-0.48-5.el7.noarch                         9/42
  Verifying  : perl-HTTP-Message-6.06-6.el7.noarch                      10/42
  Verifying  : perl-Digest-MD5-2.52-3.el7.x86_64                        11/42
  Verifying  : perl-HTTP-Date-6.02-8.el7.noarch                         12/42
  Verifying  : perl-WWW-RobotRules-6.02-5.el7.noarch                    13/42
  Verifying  : perl-XML-NamespaceSupport-1.11-10.el7.noarch             14/42
  Verifying  : perl-IO-Socket-SSL-1.94-7.el7.noarch                     15/42
  Verifying  : perl-Mozilla-CA-20130114-5.el7.noarch                    16/42
  Verifying  : 3:perl-version-0.99.07-3.el7.x86_64                      17/42
  Verifying  : perl-DBD-Pg-2.19.3-4.el7.x86_64                          18/42
  Verifying  : perl-Encode-Locale-1.03-5.el7.noarch                     19/42
  Verifying  : perl-Data-Dumper-2.145-3.el7.x86_64                      20/42
  Verifying  : 1:perl-XML-LibXML-2.0018-5.el7.x86_64                    21/42
  Verifying  : perl-IO-Socket-IP-0.21-5.el7.noarch                      22/42
  Verifying  : perl-Net-SSLeay-1.55-6.el7.x86_64                        23/42
  Verifying  : perl-HTTP-Negotiate-6.01-5.el7.noarch                    24/42
  Verifying  : perl-Business-ISBN-Data-20120719.001-2.el7.noarch        25/42
  Verifying  : 1:perl-Compress-Raw-Zlib-2.061-4.el7.x86_64              26/42
  Verifying  : perl-libwww-perl-6.05-2.el7.noarch                       27/42
  Verifying  : perl-HTTP-Daemon-6.01-8.el7.noarch                       28/42
  Verifying  : perl-LWP-MediaTypes-6.02-2.el7.noarch                    29/42
  Verifying  : perl-XML-SAX-0.99-9.el7.noarch                           30/42
  Verifying  : perl-PlRPC-0.2020-14.el7.noarch                          31/42
  Verifying  : perl-DBI-1.627-4.el7.x86_64                              32/42
  Verifying  : perl-Net-HTTP-6.06-2.el7.noarch                          33/42
  Verifying  : 1:perl-TimeDate-2.30-2.el7.noarch                        34/42
  Verifying  : 1:perl-Digest-SHA-5.85-4.el7.x86_64                      35/42
  Verifying  : perl-IO-HTML-1.00-2.el7.noarch                           36/42
  Verifying  : perl-XML-SAX-Base-1.08-7.el7.noarch                      37/42
  Verifying  : perl-Digest-1.17-245.el7.noarch                          38/42
  Verifying  : perl-HTML-Tagset-3.20-15.el7.noarch                      39/42
  Verifying  : pgbackrest-2.14-1.rhel7.x86_64                           40/42
  Verifying  : perl-URI-1.60-9.el7.noarch                               41/42
  Verifying  : perl-File-Listing-6.04-7.el7.noarch                      42/42 Installed:
  pgbackrest.x86_64 0:2.14-1.rhel7
Dependency Installed:
  mailcap.noarch 0:2.1.41-2.el7                                perl-Business-ISBN.noarch 0:2.06-2.el7
  perl-Business-ISBN-Data.noarch 0:20120719.001-2.el7          perl-Compress-Raw-Bzip2.x86_64 0:2.061-3.el7
  perl-Compress-Raw-Zlib.x86_64 1:2.061-4.el7                  perl-DBD-Pg.x86_64 0:2.19.3-4.el7
  perl-DBI.x86_64 0:1.627-4.el7                                perl-Data-Dumper.x86_64 0:2.145-3.el7
  perl-Digest.noarch 0:1.17-245.el7                            perl-Digest-MD5.x86_64 0:2.52-3.el7
  perl-Digest-SHA.x86_64 1:5.85-4.el7                          perl-Encode-Locale.noarch 0:1.03-5.el7
  perl-File-Listing.noarch 0:6.04-7.el7                        perl-HTML-Parser.x86_64 0:3.71-4.el7
  perl-HTML-Tagset.noarch 0:3.20-15.el7                        perl-HTTP-Cookies.noarch 0:6.01-5.el7
  perl-HTTP-Daemon.noarch 0:6.01-8.el7                         perl-HTTP-Date.noarch 0:6.02-8.el7
  perl-HTTP-Message.noarch 0:6.06-6.el7                        perl-HTTP-Negotiate.noarch 0:6.01-5.el7
  perl-IO-Compress.noarch 0:2.061-2.el7                        perl-IO-HTML.noarch 0:1.00-2.el7
  perl-IO-Socket-IP.noarch 0:0.21-5.el7                        perl-IO-Socket-SSL.noarch 0:1.94-7.el7
  perl-JSON-PP.noarch 0:2.27202-2.el7                          perl-LWP-MediaTypes.noarch 0:6.02-2.el7
  perl-Mozilla-CA.noarch 0:20130114-5.el7                      perl-Net-Daemon.noarch 0:0.48-5.el7
  perl-Net-HTTP.noarch 0:6.06-2.el7                            perl-Net-LibIDN.x86_64 0:0.12-15.el7
  perl-Net-SSLeay.x86_64 0:1.55-6.el7                          perl-PlRPC.noarch 0:0.2020-14.el7
  perl-TimeDate.noarch 1:2.30-2.el7                            perl-URI.noarch 0:1.60-9.el7
  perl-WWW-RobotRules.noarch 0:6.02-5.el7                      perl-XML-LibXML.x86_64 1:2.0018-5.el7
  perl-XML-NamespaceSupport.noarch 0:1.11-10.el7               perl-XML-SAX.noarch 0:0.99-9.el7
  perl-XML-SAX-Base.noarch 0:1.08-7.el7                        perl-libwww-perl.noarch 0:6.05-2.el7
  perl-version.x86_64 3:0.99.07-3.el7
Complete!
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
