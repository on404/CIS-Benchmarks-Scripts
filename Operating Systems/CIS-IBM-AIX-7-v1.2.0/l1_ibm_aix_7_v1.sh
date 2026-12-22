#!/usr/bin/env bash
# CIS IBM AIX 7 Benchmark v1.2.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_ibm_aix_7_v1.sh                             list the settings, change nothing
#   ./l1_ibm_aix_7_v1.sh --show                      list them with their commands and checks
#   ./l1_ibm_aix_7_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_ibm_aix_7_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_ibm_aix_7_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_ibm_aix_7_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_ibm_aix_7_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='AIX'; WANT_ID=''; WANT_VERSION='7'
NAME='l1_ibm_aix_7_v1'; PRODUCT='IBM AIX 7'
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

TOTAL=160; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1 all review 'Ensure system configuration is documented and verified regularly' 'a long script had wrapped lines' <<'CIS_COMMANDS'
set -e
/usr/bin/mkdir -p /var/log/syslog
/usr/bin/touch /var/log/syslog/inventory.log

#!/usr/bin/ksh
/usr/bin/egrep "^local1.info /var/log/syslog/inventory.log" /etc/syslog.conf >/dev/null || true
if [ $? != 0 ]; then
  print "local1.info /var/log/syslog/inventory.log rotate time 1d files 30 compress" >> /etc/syslog.conf
  refresh -s syslogd || startsrc -s syslogd
fi

#!/usr/bin/ksh
/usr/bin/crontab -l | /usr/bin/egrep "/usr/sbin/lsconf -v" >/dev/null
if [ $? != 0 ]; then
  print "0 0 * * * /usr/sbin/lsconf -v | /usr/bin/logger -p local1.info -t Inventory" >> /var/spool/cron/crontabs/root
  /usr/sbin/lsconf -v | /usr/bin/logger -p local1.info -t Inventory
fi
:
CIS_COMMANDS

setting 2.4 all ready 'Ensure Unauthorized Applications are reported' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/trustchk -p TE=ON CHKEXEC=ON

/usr/bin/mkdir -p /var/log/syslog
/usr/bin/touch /var/log/syslog/kernel.log
cis_add_lines /etc/syslog.conf "kern.info /var/log/syslog/kernel.log rotate time 1d files 30 compress"
/usr/bin/refresh -s syslogd || /usr/bin/startsrc -s syslogd
:
CIS_COMMANDS

setting 2.7 all review 'Ensure unused symbolic links are removed' 'it deletes files outside the backup, so --undo cannot bring them back' <<'CIS_COMMANDS'
set -e
find -L / \( -fstype jfs -o -fstype jfs2 \) -type l | xargs rm
:
CIS_COMMANDS

setting 3.1 all ready 'Ensure default user umask is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a umask=027
:
CIS_COMMANDS

setting 3.2 all review 'Ensure world writable directories have the SVTX bit set' 'the next step depends on what the command shows; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
find / \( -fstype jfs -o -fstype jfs2 \) -type d -perm -o+w ! -perm -1000 -ls

chmod o+t ${dir}

chmod o-w ${dir}
:
CIS_COMMANDS

setting 3.4 all review 'Ensure world writable files are secured' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find / \( -fstype jfs -o -fstype jfs2 \) -type f -perm -o+w -exec chmod o-w {} +
:
CIS_COMMANDS

setting 3.5 all review 'Ensure there are no group staff writable files' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find / \( -fstype jfs -o -fstype jfs2 \) -type f -perm -g+w -group staff -exec chmod g-w {} +
:
CIS_COMMANDS

setting 3.6 all review 'Ensure no files or directories without an owner and a group exist' 'it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/bin/chown <owner> <file>
/usr/bin/chgrp <group> <file>

[[ -f <file> ]] && /usr/bin/rm -f <file>
[[ -d <file> ]] && /usr/bin/rmdir <file>
:
CIS_COMMANDS

setting 4.1.1.1 all review 'Ensure access on root user smit.log is configured' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
HOME=~root
if (test ${HOME} != "/")
then
  HOME=${HOME}/
fi
chmod u=rw,g=r,o-rwx ${HOME}smit.log
chown root:system ${HOME}smit.log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root security /etc/group
cis_mode u=rw,go=r /etc/group
CIS_CHECK
setting 4.1.1.2 all ready 'Ensure access on /etc/group is configured' '' <<'CIS_COMMANDS'
set -e
chown root:security /etc/group
chmod u=rw,go=r /etc/group
:
CIS_COMMANDS

setting 4.1.1.3 all review 'Ensure access on /etc/inetd.conf is configured' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chmod u=rw,go=r /etc/inetd.conf
chown root:system /etc/inetd.conf
trustchk -u /etc/inetd.conf mode=644
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner bin bin /etc/motd
cis_mode u=rw,go=r /etc/motd
CIS_CHECK
setting 4.1.1.4 all ready 'Ensure access on /etc/motd is configured' '' <<'CIS_COMMANDS'
set -e
chown bin:bin /etc/motd
chmod u=rw,go=r /etc/motd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root security /etc/passwd
cis_mode u=rw,go=r /etc/passwd
CIS_CHECK
setting 4.1.1.5 all ready 'Ensure access on /etc/passwd is configured' '' <<'CIS_COMMANDS'
set -e
chown root:security /etc/passwd
chmod u=rw,go=r /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /etc/ssh/ssh_banner
cis_mode u=rw,go=r /etc/ssh/ssh_banner
CIS_CHECK
setting 4.1.1.7 all ready 'Ensure access to /etc/ssh/ssh_banner is configured' '' <<'CIS_COMMANDS'
set -e
chown root:system /etc/ssh/ssh_banner
chmod u=rw,go=r /etc/ssh/ssh_banner
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/ssh/ssh_config
cis_owner root system /etc/ssh/ssh_config
CIS_CHECK
setting 4.1.1.8 all ready 'Ensure access on /etc/ssh/ssh_config is configured' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/ssh/ssh_config
chown root:system /etc/ssh/ssh_config
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /etc/ssh/sshd_config
cis_mode u=rw,go=r /etc/ssh/sshd_config
CIS_CHECK
setting 4.1.1.9 all ready 'Ensure access on /etc/ssh/sshd_config is configured' '' <<'CIS_COMMANDS'
set -e
chown root:system /etc/ssh/sshd_config
chmod u=rw,go=r /etc/ssh/sshd_config
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root sys /var/adm/cron/at.allow
cis_mode u=r,go= /var/adm/cron/at.allow
CIS_CHECK
setting 4.1.1.10 all ready 'Ensure access on /var/adm/cron/at.allow is configured' '' <<'CIS_COMMANDS'
set -e
chown root:sys /var/adm/cron/at.allow
chmod u=r,go= /var/adm/cron/at.allow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root sys /var/adm/cron/cron.allow
cis_mode u=r,go= /var/adm/cron/cron.allow
CIS_CHECK
setting 4.1.1.11 all ready 'Ensure access on /var/adm/cron/cron.allow is configured' '' <<'CIS_COMMANDS'
set -e
chown root:sys /var/adm/cron/cron.allow
chmod u=r,go= /var/adm/cron/cron.allow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode ug=rw,o= /var/adm/cron/log
cis_owner bin cron /var/adm/cron/log
CIS_CHECK
setting 4.1.1.12 all ready 'Ensure access on /var/adm/cron/log is configured' '' <<'CIS_COMMANDS'
set -e
chmod ug=rw,o= /var/adm/cron/log
chown bin:cron /var/adm/cron/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /var/ct/RMstart.log
cis_mode u-x,g-wx,o-rwx /var/ct/RMstart.log
CIS_CHECK
setting 4.1.1.13 all ready 'Ensure access on /var/ct/RMstart.log is configured' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chown root:system /var/ct/RMstart.log
/usr/bin/chmod u-x,g-wx,o-rwx /var/ct/RMstart.log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /var/tmp/dpid2.log
cis_mode u-x,g-wx,o-rwx /var/tmp/dpid2.log
CIS_CHECK
setting 4.1.1.14 all ready 'Ensure access on /var/tmp/dpid2.log is configured' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chown root:system /var/tmp/dpid2.log
/usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/dpid2.log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /var/tmp/hostmibd.log
cis_mode u-x,g-wx,o-rwx /var/tmp/hostmibd.log
CIS_CHECK
setting 4.1.1.15 all ready 'Ensure access on /var/tmp/hostmibd.log is configured' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chown root:system /var/tmp/hostmibd.log
/usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/hostmibd.log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /var/tmp/snmpd.log
cis_mode u-x,g-wx,o-rwx /var/tmp/snmpd.log
CIS_CHECK
setting 4.1.1.16 all ready 'Ensure access on /var/tmp/snmpd.log is configured' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chown root:system /var/tmp/snmpd.log
/usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/snmpd.log
:
CIS_COMMANDS

setting 4.1.1.17 all review 'Ensure access is configured for commands referenced by crontab entries' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
crontab -l |egrep -v '^#' |awk '{print $6}' |grep "^/" |sort -u | while read CMD
do
CMD=${CMD:-$(pwd)}
while [[ -a ${CMD} ]]
do
[[ "$(ls -ld ${CMD})" = @([-d]???????w? *) ]] && print " WARNING ${CMD} is world writable"
[[ "$(ls -ld ${CMD})" = @([-d]????w???? *) ]] && print " WARNING ${CMD} is group writable"
[[ "$(ls -ld ${CMD} |awk '{print $3}')" != @(root|bin) ]] && print " WARNING ${CMD} is not owned by root or bin"
CMD=${CMD%/*}
done
done

chmod g-w <name>

chmod o-w <name>

chmod go-w <name>

chown <new user> <name>
:
CIS_COMMANDS

setting 4.1.1.18 all review 'Ensure local interactive user dot files access is configured' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
lsuser -a home ALL |cut -f2 -d= |egrep -v "^/$|/etc|/bin|/var|/usr|/usr/sys" |while read homedir;
do
if [[ -d ${homedir} ]];
then
echo "Removing 'go-w' from all user confguration files in '${homedir}'"
ls -a ${homedir} |egrep "^\.[a-z]" |while read file;
do
if [[ -f "${homedir}/${file}" ]];
then
echo "Running 'chmod go-w' on '${homedir}/${file}'"
chmod go-w "${homedir}/${file}"
fi
done
else
echo "ERROR - no home directory for '${homedir}'"
fi
done
:
CIS_COMMANDS

setting 4.1.1.19 all review 'Ensure SUID and SGID files are reviewed' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
find / \( -fstype jfs -o -fstype jfs2 \) \( -perm -04000 -o -perm -02000 \) -type f -ls

find / \( -perm -04000 -o -perm -02000 \) -type f -ls

chmod u-s <file>
chmod g-s <file>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root system /var/tmp/snmpdv3.log
cis_mode u-x,g-wx,o-rwx /var/tmp/snmpdv3.log
CIS_CHECK
setting 4.1.1.20 all ready 'Ensure access on /var/tmp/snmpdv3.log is configured' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chown root:system /var/tmp/snmpdv3.log
/usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/snmpdv3.log
:
CIS_COMMANDS

setting 4.1.2.1 all review 'Ensure local user Home directories exists' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
lsuser -R files -a id home account_locked ALL | while read name ids homes locks rest;
do
  uid=$(echo ${ids} | cut -f2 -d =)
  if [[ ${uid} -ge 200 ]]; then
    home=$(echo ${homes} | cut -f2 -d =)
    locked=$(echo ${locks} | cut -f2 -d =)
    if [[ ${locked} == "true" ]]; then
        continue
    elif [[ ! -d ${home} ]]; then
        /usr/bin/printf "Locked Account [%s]: Missing \${HOME} at: %-32s\n" ${name} ${home}
        /usr/bin/chuser -R files account_locked=true ${name}
    fi
  fi
done
CIS_COMMANDS

setting 4.1.2.2 all review 'Ensure HOME directories are owned by root or the UID specified in /etc/passwd' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
lsuser -R files -a id home account_locked ALL | while read name ids homes locks rest;
do
    uid=$(echo ${ids} | cut -f2 -d =)
    if [[ ${uid} -ge 200 ]]; then
        home=$(echo ${homes} | cut -f2 -d =)
        locked=$(echo ${locks} | cut -f2 -d =)
        if [[ ${home} == "/dev/null" || ${locked} == "true" ]]; then
            continue
        elif [[ ! -d ${home} ]]; then
            /usr/bin/printf "%-32s does not exist; Run appropriate CIS remediation\n" ${home} ${name}
            continue
        else
            /usr/bin/perl -e '
                $user=$ARGV[0]; $hd=$ARGV[1]; $uid=$ARGV[2]; $huid=((stat $hd)[4]);
                if ($huid != $uid && $huid != 0) {
                    printf("Locked Account: %s does not own %s.\n", ${user},${hd});
                    exit(1); # triggers command after OR (||)
                }' ${name} ${home} ${uid} || \
                    /usr/bin/chuser -R files account_locked=true $name
        fi
    fi
done
CIS_COMMANDS

setting 4.1.2.3 all review 'Ensure Home directory write access is restricted to owner' 'a long script had wrapped lines; it restarts the computer or removes data' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# home_mode_acl: 4.8.1.3
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
typeset -i UIDCK=$1
typeset -i ret=0
if test $UIDCK == 0; then
  UIDCK=200
fi
lsuser -R files -a id home account_locked ALL | while read name ids homes locks rest;
do
  uid_check=$(echo ${ids} | cut -f2 -d =)
  if [[ ${uid_check} -ge ${UIDCK} ]]; then
    home=$(echo ${homes} | cut -f2 -d =)
    locked=$(echo ${locks} | cut -f2 -d =)
    if [[ ${home} == "/dev/null" || ${locked} == "true" ]]; then
      continue
    elif [[ ! -d ${home} ]]; then
      /usr/bin/printf "%-32s does not exist; locking account named [%s]\n" ${home} ${name}
      chuser -R files account_locked=true $name
    else [[ ${home} != "/" && ${home} != "/dev/null" ]]
      perl -e '$f=$ARGV[0]; $m=(stat $f)[2];\
        exit (($m & 022) + 1) if ($m & 0200000000);\
        exit($m & 022);' $home
        # exit($m&022 +1) if ($m & 0200000000) else exit ($m &022); ' $home
      ret=$?
      [[ $ret == 0 ]] && continue
      if (( $ret & 022 )); then
        printf "%s: had group or world write mode\n" $home
        chmod og-w ${home}
      fi
      if (($ret & 1)); then
        printf "%s: had ACL defined and enabled\n" $home
        rm -rf /tmp/$$/${home}
        mkdir -p /tmp/$$/${home}
        aclget /tmp/$$/${home} | aclput ${home}
        rm -rf /tmp/$$/${home}
      fi
    fi
  fi
done
CIS_COMMANDS

setting 4.1.2.4 all review 'Ensure access on /audit and /etc/security/audit is configured' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
AUDITDIRS="/etc/security/audit /audit"
find ${AUDITDIRS} | grep -v 'lost+found' | xargs chown root:audit
find ${AUDITDIRS} -type d | grep -v 'lost+found' | xargs chmod g-w,o-rwx find ${AUDITDIRS} ! -type d | grep -v 'lost+found' | xargs chmod -R u-x,g-wx,o-rwx
done
CIS_COMMANDS

setting 4.1.2.5 all review 'Ensure access to /etc/security is configured' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022, 2025
EXCLUDE="security/(aixpert|audit|ice)"
find /etc/security -type d | \
 /usr/bin/egrep -v ${EXCLUDE} | \
 /usr/bin/sort | xargs ls -led | \
 /usr/bin/awk '{print $1 " " $3 " " $4 " " $9}' | \
 /usr/bin/grep -v drwxr-s---- | \
 awk '{print $NF}' | while read SECDIR; do
  /usr/bin/find ${SECDIR} | /usr/bin/grep -v ${EXCLUDE} | /usr/bin/xargs chown root:security
  /usr/bin/find ${SECDIR} -type d | /usr/bin/grep -v ${EXCLUDE} | /usr/bin/xargs chmod g-w+s,o-rwx
  /usr/bin/find ${SECDIR} -type f | /usr/bin/grep -v ${EXCLUDE} | /usr/bin/xargs chmod u-x,g-wx,o-rwx
  done
CIS_COMMANDS

setting 4.1.2.6 all ready 'Ensure access on /var/adm/ras is configured' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chmod o-rw /var/adm/ras/*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner adm adm /var/adm/sa
cis_mode u=rwx,go=rx /var/adm/sa
CIS_CHECK
setting 4.1.2.7 all ready 'Ensure access on /var/adm/sa is configured' '' <<'CIS_COMMANDS'
set -e
chown adm:adm /var/adm/sa
chmod u=rwx,go=rx /var/adm/sa
:
CIS_COMMANDS

setting 4.1.2.8 all review 'Ensure access on /var/spool/cron/crontabs is configured' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
#; remove any extended ACL information
echo | aclput /var/spool/cron/crontabs
#; remove other access from all
chmod -R o= /var/spool/cron/crontabs
#; set UID:GID to bin:cron to `/var/spool/cron/crontabs` and correct modes on directory and files within directory
chown bin:cron /var/spool/cron/crontabs
chgrp -R cron /var/spool/cron/crontabs
#; set modes on directory and files within directory
chmod ug=rwx,o= /var/spool/cron/crontabs
chmod a-w /var/spool/cron/crontabs
#; add or update entry in TCB
trustchk -a /var/spool/cron/crontabs size=VOLATILE >/dev/null 2>&1 || trustchk -u /var/spool/cron/crontabs owner=bin group=cron mode=770
CIS_COMMANDS

setting 4.1.2.9 all review 'Ensure access on /var/spool/cron/atjobs is configured' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/ksh
#; remove any extended ACL information
echo | aclput /var/spool/cron/atjobs
#; remove other access from all
chmod -R o= /var/spool/cron/atjobs
#; set UID:GID to bin:cron to `/var/spool/cron/atjobs` and correct modes on directory
chown bin:cron /var/spool/cron/atjobs
#; remove world access on directory and files within directory
chmod -R o= /var/spool/cron/atjobs
#; add or update entry in TCB
trustchk -a /var/spool/cron/atjobs size=VOLATILE >/dev/null 2>&1 || trustchk -u /var/spool/cron/atjobs owner=bin group=cron mode=770
CIS_COMMANDS

setting 4.1.2.10 all review 'Ensure all directories in root PATH access are configured' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
echo "/:${PATH}" | tr ':' '\n' | grep "^/" | sort -u | while read DIR
do
DIR=${DIR:-$(pwd)}
print "Checking ${DIR}"
while [[ -d ${DIR} ]]
do
[[ "$(ls -ld ${DIR})" = @(d???????w? *) ]] && print " WARNING ${DIR} is world writable" || print " ${DIR} is not world writable"
[[ "$(ls -ld ${DIR})" = @(d????w???? *) ]] && print " WARNING ${DIR} is group writable" || print " ${DIR} is not group writable"
[[ "$(ls -ld ${DIR} |awk '{print $3}')" != @(root|bin) ]] && print " WARNING ${DIR} is not owned by root or bin"
DIR=${DIR%/*}
done
done

chmod g-w <dir name>

chmod o-w <dir name>

chmod go-w <dir name>

chown <owner> <dir name>

echo "/:${PATH}" | tr ':' '\n' | grep "^/" | sort -u | while read DIR
do
DIR=${DIR:-$(pwd)}
while [[ -d ${DIR} ]]
do
[[ "$(ls -ld ${DIR})" = @(d???????w? *) ]] && chmod o-w ${DIR} && print "Removing world write from ${DIR}"
[[ "$(ls -ld ${DIR})" = @(d????w???? *) ]] && chmod g-w ${DIR} && print "Removing group write from ${DIR}"
DIR=${DIR%/*}
done
done
:
CIS_COMMANDS

setting 4.1.2.11 all ready 'Ensure root user has a dedicated home directory' '' <<'CIS_COMMANDS'
set -e
mkdir /root

chown root:system /root
chmod 0700 /root

chuser home=/root root
:
CIS_COMMANDS

setting 4.2.1 all ready 'Ensure NIS client is not installed' '' <<'CIS_COMMANDS'
set -e
stopsrc -g yp

installp -u bos.net.nis.client
:
CIS_COMMANDS

setting 4.2.2 all review 'Ensure NIS server services are not in use' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -g yp

installp -u bos.net.nis.server

stopsrc -g yp

installp -u bos.net.nis.server

touch /var/yp/securenets
chmod u=rw,go= /var/yp/securenets
chown root:system /var/yp/securenets

stopsrc -g yp
startsrc -g yp
:
CIS_COMMANDS

setting 4.2.7 all ready 'Ensure snmpd is not installed' '' <<'CIS_COMMANDS'
set -e
installp -ug bos.net.tcp.snmp bos.net.tcp.snmpd
:
CIS_COMMANDS

setting 4.3.1.1 all ready 'Ensure writesrv service is not in use' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/chitab "writesrv:23456789:off:/usr/bin/startsrc -swritesrv"

/usr/bin/stopsrc -s writesrv
:
CIS_COMMANDS

setting 4.3.1.2 all ready 'Ensure dt service is not in use' '' <<'CIS_COMMANDS'
set -e
rmitab dt
rmitab dt_nogb
:
CIS_COMMANDS

setting 4.3.1.3 all ready 'Ensure piobe service is not in use' '' <<'CIS_COMMANDS'
set -e
rmitab piobe
:
CIS_COMMANDS

setting 4.3.1.4 all ready 'Ensure qdaemon service is not in use' '' <<'CIS_COMMANDS'
set -e
rmitab qdaemon
:
CIS_COMMANDS

setting 4.3.1.5 all review 'Ensure rcnfs service is not in use' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chitab "rcnfs:23456789:off:/etc/rc.nfs > /dev/console 2>&1 # Start NFS Daemons"
:
CIS_COMMANDS

setting 4.3.1.6 all ready 'Ensure snapp is not installed' '' <<'CIS_COMMANDS'
set -e
installp -u bos.net.snapp
:
CIS_COMMANDS

setting 4.3.1.7 all ready 'Ensure NIM master is not installed' '' <<'CIS_COMMANDS'
set -e
installp -u bos.sysmgt.nim.master bos.sysmgt.nim.spot
:
CIS_COMMANDS

setting 4.3.2.1 all review 'Ensure inetd daemon is disabled when no additional services are required' 'part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
refresh -s inetd
lssrc -ls inetd

chrctcp -d inetd
stopsrc -s inetd
:
CIS_COMMANDS

setting 4.3.2.2 all review 'Ensure dhcp client services are not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.dhcp bos.net.tcp.client

#!/usr/bin/ksh
DAEMONS="dhcpcd dhcpcd6"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.3 all review 'Ensure dhcp relay services are not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.dhcpd bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="dhcprd"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.4 all review 'Ensure dhcp server services are not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.dhcpd bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="dhcpsd"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.5 all review 'Ensure gated is not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.gated bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="gated"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.6 all review 'Ensure hostmibd is not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.snmpd bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="hostmibd"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.8 all review 'Ensure dns server services are not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.bind bos.net.tcp.server bind.rte

#!/usr/bin/ksh
DAEMONS="named"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.10 all ready 'Ensure routed is not in use' '' <<'CIS_COMMANDS'
#!/usr/bin/ksh
DAEMONS="routed"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
CIS_COMMANDS

setting 4.3.2.11 all review 'Ensure rwhod is not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.rcmd_server bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="rwhod"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.12 all review 'Ensure sendmail is not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.sendmail bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="sendmail"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.2.13 all review 'Ensure timed is not in use' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u bos.net.tcp.timed bos.net.tcp.server

#!/usr/bin/ksh
DAEMONS="timed"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
:
CIS_COMMANDS

setting 4.3.4.1 all review 'Ensure bootps daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'bootps' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.2 all review 'Ensure chargen daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'chargen' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.3 all review 'Ensure comsat daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'comsat' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.4 all review 'Ensure daytime daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'daytime' -p tcp
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'daytime' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.5 all review 'Ensure discard daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'discard' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.6 all review 'Ensure echo daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'echo' -p tcp
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'echo' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.7 all review 'Ensure exec daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'exec' -p 'tcp6'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.8 all review 'Ensure finger daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'finger' -p tcp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.9 all review 'Ensure ftpd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'ftp' -p 'tcp6'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.10 all review 'Ensure imap2 daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'imap2' -p tcp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.11 all review 'Ensure instsrv daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'instsrv' -p 'tcp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.12 all review 'Ensure klogin daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'klogin' -p tcp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.13 all review 'Ensure kshell daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'kshell' -p tcp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.14 all review 'Ensure netstat daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'netstat' -p 'tcp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.15 all review 'Ensure ntalk daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'ntalk' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.16 all review 'Ensure pcnfsd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'pcnfsd' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.17 all review 'Ensure pop3 daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'pop3' -p tcp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.18 all review 'Ensure rexd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rexd' -p 'tcp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.19 all ready 'Ensure rlogin daemon is not in use' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/chsubserver -r inetd -C /etc/inetd.conf -d  -v 'login' -p tcp6
/usr/bin/lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.20 all review 'Ensure rquotad daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rquotad' -p 'udp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.21 all review 'Ensure rstatd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'rstatd' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.22 all review 'Ensure rsync daemon is not in use' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/sbin/installp -u rsync.rte

chsubserver -r inetd -C /etc/inetd.conf -d  -v 'rsync' -p 'tcp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.23 all review 'Ensure rusersd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rusersd' -p 'udp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.24 all review 'Ensure rwalld daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rwalld' -p 'udp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.25 all review 'Ensure shell daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'shell' -p 'tcp6'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.26 all review 'Ensure sprayd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'sprayd' -p udp
lssrc -s inetd && refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.27 all review 'Ensure talk daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'talk' -p 'udp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.28 all review 'Ensure telnetd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'telnet' -p 'tcp6'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.29 all review 'Ensure tftpd daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'tftp' -p 'udp6'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.30 all review 'Ensure time daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'time' -p 'tcp'
chsubserver -r inetd -C /etc/inetd.conf -d -v 'time' -p 'udp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.31 all review 'Ensure uucp daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'uucp' -p 'tcp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.3.4.32 all review 'Ensure xmquery daemon is not in use' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chsubserver -r inetd -C /etc/inetd.conf -d -v 'xmquery' -p 'udp'
refresh -s inetd
:
CIS_COMMANDS

setting 4.4.1.1 all review 'Ensure NFS client mounts are disabled in /etc/filesystems' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
stopsrc -g nfs
:
CIS_COMMANDS

setting 4.4.1.2 all review 'Ensure NFS server services are not in use' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
installp -u bos.net.nfs.server
:
CIS_COMMANDS

setting 4.4.1.4 all review 'Ensure localhost aliases do not exist in /etc/exports' 'it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
cp -p /etc/exports /etc/exports.pre_cis
:
CIS_COMMANDS

setting 4.6.1.1 all review 'Ensure CDE is not installed' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
installp -up <fileset name>

installp -ug <fileset name>
:
CIS_COMMANDS

setting 4.6.1.5 all ready 'Ensure CDE daemons have sgid and suid mode disabled' '' <<'CIS_COMMANDS'
set -e
chmod ug-s /usr/dt/bin/dtaction
chmod ug-s /usr/dt/bin/dtappgather
chmod ug-s /usr/dt/bin/dtprintinfo
chmod ug-s /usr/dt/bin/dtsession
:
CIS_COMMANDS

setting 4.6.1.6 all review 'Ensure CDE remote GUI login is disabled' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
mkdir -p /etc/dt/config
cp /usr/dt/config/Xconfig /etc/dt/config

Dtlogin.requestPort:       0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root bin /etc/dt/config/Xconfig
cis_mode go-w /etc/dt/config/Xconfig
CIS_CHECK
setting 4.6.1.9 all review 'Ensure access to /etc/dt/config/Xconfig is configured' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chown root:bin /etc/dt/config/Xconfig
chmod go-w /etc/dt/config/Xconfig
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root bin /etc/dt/config/Xservers
cis_mode go-w /etc/dt/config/Xservers
CIS_CHECK
setting 4.6.1.10 all review 'Ensure the file /etc/dt/config/Xservers is configured' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chown root:bin /etc/dt/config/Xservers
chmod go-w /etc/dt/config/Xservers
:
CIS_COMMANDS

setting 4.6.1.11 all ready 'Ensure access to Xresources is configured' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /etc/dt/config/ ] || compgen -G '/etc/dt/config/*/Xresources' > /dev/null; then
   chown root:sys /etc/dt/config/*/Xresources
   chmod u-x,go-wx /etc/dt/config/*/Xresources
fi
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/ftpusers "root"
CIS_CHECK
setting 4.6.2.1 all ready 'Ensure root access to ftpd is disabled' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/ftpusers "root"
:
CIS_COMMANDS

setting 4.6.2.2 all review 'Ensure ftpd login banner is configured' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
dspcat -g /usr/lib/nls/msg/en_US/ftpd.cat > /tmp/ftpd.tmp
sed "s/\"\%s FTP server (\%s) ready.\"/\"\%s Authorized uses only. All activity may be monitored and reported\"/" /tmp/ftpd.tmp > /tmp/ftpd.msg gencat /usr/lib/nls/msg/en_US/ftpd.cat /tmp/ftpd.msg
rm /tmp/ftpd.tmp /tmp/ftpd.msg
:
CIS_COMMANDS

setting 4.6.3.3 all review 'Ensure sftp-server arguments are configured' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
/usr/bin/stopsrc -s sshd; /usr/bin/sleep 5; /usr/bin/startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.4 all review 'Ensure sshd access is configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.5 all review 'Ensure sshd Banner is configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.6 all review 'Ensure sshd Ciphers are configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.7 all review 'Ensure sshd HostbasedAuthentication is disabled' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.8 all review 'Ensure sshd IgnoreRhosts is enabled' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.10 all review 'Ensure sshd LogLevel is configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.11 all review 'Ensure sshd MACs are configured' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.12 all review 'Ensure sshd MaxAuthTries is configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.13 all review 'Ensure sshd PermitEmptyPasswords is disabled' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.3.14 all review 'Ensure sshd PermitRootLogin is configured' 'a long script had wrapped lines; part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/ksh
PREFERRED_SETTING="prohibit-password"
umask 077
set $(/usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config)
echo $?
if [[ ! -z $1 ]]; then
  #  Look for a setting and change to no if anything else
  if [[ $2 != ${PREFERRED_SETTING} ]]; then
    sed "s/^PermitRootLogin \{1\}[^ ]\{1,\}/PermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config >/tmp/sshd_config.$$
  fi
else
  #  Look for a comment and append
  sed "/^# \{0,\}PermitRootLogin/ a\^JPermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config  >/tmp/sshd_config.$$
fi
if [[ -e /tmp/sshd_config.$$ ]]; then
  diff -u /tmp/sshd_config.$$  /etc/ssh/sshd_config
  rm /tmp/sshd_config.$$
elif
  # Verify setting is specified
  /usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config >>/dev/null
  if [[ $? -ne 0 ]]; then
    print "PermitRootLogin ${PREFERRED_SETTING}" >> /etc/ssh/sshd_config
  fi
fi

stopsrc -s sshd
sleep 5
startsrc -s sshd
CIS_COMMANDS

setting 4.6.3.16 all review 'Ensure sshd PermitUserEnvironment is disabled' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
stopsrc -s sshd
startsrc -s sshd
:
CIS_COMMANDS

setting 4.6.4.1 all review 'Ensure sendmail version information is hidden' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
cp -p /etc/mail/sendmail.cf /etc/mail/sendmail.cf.pre_cis
:
CIS_COMMANDS

setting 4.6.4.3 all review 'Ensure access to /etc/mail/sendmail.cf is configured' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
chmod u=rw,g=r,o= /etc/mail/sendmail.cf
chown root.system /etc/mail/sendmail.cf
trustchk -u /etc/mail/sendmail.cf mode owner group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode ug=rwx,o= /var/spool/clientmqueue
cis_owner smmsp.smmsp '' /var/spool/clientmqueue
CIS_CHECK
setting 4.6.4.4 all ready 'Ensure access to /var/spool/clientmqueue is configured' '' <<'CIS_COMMANDS'
set -e
chmod ug=rwx,o=   /var/spool/clientmqueue
chown smmsp.smmsp /var/spool/clientmqueue
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u=rwx,go= /var/spool/mqueue
cis_owner root '' /var/spool/mqueue
CIS_CHECK
setting 4.6.4.5 all ready 'Ensure access to /var/spool/mqueue is configured' '' <<'CIS_COMMANDS'
set -e
chmod u=rwx,go= /var/spool/mqueue
chown root /var/spool/mqueue
:
CIS_COMMANDS

setting 4.7.1 all review 'Ensure herald is configured' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/login.cfg -s default -a herald="Authorized users only. All activity may be monitored and reported.\\nlogin: "
:
CIS_COMMANDS

setting 4.7.2 all ready 'Ensure logindelay is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/login.cfg -s default -a logindelay=10
:
CIS_COMMANDS

setting 4.7.3 all ready 'Ensure loginretries is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a loginretries=5
:
CIS_COMMANDS

setting 4.7.4 all ready 'Ensure logintimeout is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/login.cfg -s usw -a logintimeout=30
:
CIS_COMMANDS

setting 4.8.1 all review 'Ensure root access is controlled' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
lsgroup SUADMIN >/dev/null || mkgroup -a SUADMIN
chuser login=false rlogin=false sugroups=SUADMIN root
:
CIS_COMMANDS

setting 4.8.2 all ready 'Ensure root user default shell is ksh' '' <<'CIS_COMMANDS'
set -e
chuser shell=/usr/bin/ksh root
:
CIS_COMMANDS

setting 4.8.3 all ready 'Ensure core dumps are disabled' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/limits -s default -a core=0 -a core_hard=0
chdev -l sys0 -a fullcore=false
:
CIS_COMMANDS

setting 4.8.6 all review 'Ensure motd is configured' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/motd
chmod u=rw,go=r /etc/motd
chown bin:bin /etc/motd
:
CIS_COMMANDS

setting 4.9.1 all ready 'Ensure Address space layout randomization is enabled' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/vmo -r -o aslr=2 -o aslr32=0 -o aslr32r=333 -o aslr64=0 -o aslr64r=33333 -o alsr_r=0
:
CIS_COMMANDS

setting 5.1.2 all review 'Ensure usernames and UIDs are unique' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chuser id=<id> <username>
:
CIS_COMMANDS

setting 5.1.4 all review 'Ensure an Inventory of Administrator accounts is established and maintained' 'part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
cnt=0
printf "%4s%68s\n" "AIX" "Administator Accounts"
lsuser -R files -a admin ALL | while read usr adm; do
if [[ ${adm} = "admin=true" ]] ; then
  printf "%12s" ${usr}
  let cnt=cnt+1
  [[ $(expr ${cnt} % 6) == 0 ]] && print
fi
done
[[ $(expr ${cnt} % 6) != 0 ]] && print
:
CIS_COMMANDS

setting 5.1.5 all review 'Ensure an Inventory of user accounts is established and maintained' 'part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
cnt=0
printf "%4s%68s\n" "AIX" "User Accounts"
lsuser -R files -a admin ALL | while read usr adm; do
if [[ ${adm} = "admin=false" ]] ; then
  printf "%12s" ${usr}
  let cnt=cnt+1
  [[ $(expr ${cnt} % 6) == 0 ]] && print
fi
done
[[ $(expr ${cnt} % 6) != 0 ]] && print
:
CIS_COMMANDS

setting 5.2.1 all ready 'Ensure histsize is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a histsize=0
:
CIS_COMMANDS

setting 5.2.3 all ready 'Ensure password history expiry is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a histexpire=52
:
CIS_COMMANDS

setting 5.2.4 all review 'Ensure passwords are controlled by password attributes' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# Copyright AIXTools, 2022
/usr/bin/grep -p NOCHECK /etc/security/passwd | /usr/bin/egrep ":$" | sed -e 's/://' | while read USER; do
  /usr/bin/pwdadm -c $USER
  /usr/bin/pwdadm -f ADMCHG $USER
done
CIS_COMMANDS

setting 5.2.5 all ready 'Ensure maxexpired is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a maxexpired=4
:
CIS_COMMANDS

setting 5.2.6 all ready 'Ensure password expiration is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a maxage=52
:
CIS_COMMANDS

setting 5.2.7 all ready 'Ensure pwd_algorithm is configured' '' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# chk_algorithm:5.2.1
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
EXPECT="usw pwd_algorithm=ssha512"
CMD="lssec -f /etc/security/login.cfg -s usw -a pwd_algorithm"
TST=$(${CMD})
[[ ${TST} == ${EXPECT} ]] && exit 0
chsec -f /etc/security/login.cfg -s usw -a pwd_algorithm=ssha512
exit $?
CIS_COMMANDS

setting 5.2.8 all review 'Ensure a strong password hashing algorithm is configured' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/ksh -e
# hash_chk:5.2.12
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
#SystemAccounts are skipped, root is treated a regular account
#pconsole is no longer a system account - being deprecated/removed SACTS1="(adm|bin|daemon|invscout|ipsec|lp|lpd|nobody|nuucp|sshd|sys|uucp)" SACTS2="(esa|srvproxy|imnadm|anonymou|ftp)"
grep 'password[[:blank:]]= .............$' /etc/security/passwd | \
  while read pass equals cryptedhash; do
    user=$(/usr/bin/grep -p $cryptedhash /etc/security/passwd |\
      /usr/bin/egrep -vp "${SACTS1}:$" |\
      /usr/bin/egrep -vp "${SACTS2}:$" |\
      /usr/bin/egrep '[a-zA-z0-9]+:$' | sed -e s/:$//)
    print ${user}: needs to update passwd
    set -x
    /usr/bin/pwdadm -c ${user}
    /usr/bin/pwdadm -f ADMCHG ${user}
    set +x
  done
CIS_COMMANDS

setting 5.2.9 all ready 'Ensure minimum password length is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minlen=14
:
CIS_COMMANDS

setting 5.2.10 all ready 'Ensure number of characters changed in new password is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a mindiff=6
:
CIS_COMMANDS

setting 5.2.11 all ready 'Ensure minalpha is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minalpha=3
:
CIS_COMMANDS

setting 5.2.12 all ready 'Ensure minother is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minother=3
:
CIS_COMMANDS

setting 5.2.13 all ready 'Ensure password maximum repeated characters is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a maxrepeats=4
:
CIS_COMMANDS

setting 5.2.14 all ready 'Ensure mindigit is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a mindigit=1
:
CIS_COMMANDS

setting 5.2.15 all ready 'Ensure minloweralpha is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minloweralpha=1
:
CIS_COMMANDS

setting 5.2.16 all ready 'Ensure minupperalpha is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minupperalpha=1
:
CIS_COMMANDS

setting 5.2.17 all ready 'Ensure minspecialchar is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minspecialchar=1
:
CIS_COMMANDS

setting 5.3.1 all ready 'Ensure user adm is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false adm
:
CIS_COMMANDS

setting 5.3.2 all ready 'Ensure user bin is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false bin
:
CIS_COMMANDS

setting 5.3.3 all ready 'Ensure user daemon is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false daemon
:
CIS_COMMANDS

setting 5.3.4 all ready 'Ensure user guest is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false guest
:
CIS_COMMANDS

setting 5.3.5 all ready 'Ensure user lpd is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false lpd
:
CIS_COMMANDS

setting 5.3.6 all ready 'Ensure user nobody is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false nobody
:
CIS_COMMANDS

setting 5.3.7 all ready 'Ensure user nuucp is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false nuucp
:
CIS_COMMANDS

setting 5.3.8 all ready 'Ensure user sys is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false sys
:
CIS_COMMANDS

setting 5.3.9 all ready 'Ensure user uucp is secured' '' <<'CIS_COMMANDS'
set -e
chuser account_locked=true login=false rlogin=false uucp
:
CIS_COMMANDS

setting 5.3.10 all review 'Ensure System Accounts cannot access system using ftp.' 'part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
lsuser -c ALL | grep -v ^#name |grep -v root | cut -f1 -d: | while read NAME;
do
if [ `lsuser -f $NAME | grep id | cut -f2 -d=` -lt 200 ] > /dev/null 2>&1;
then
echo "Would add $NAME to /etc/ftpusers"
fi
done

lsuser -c ALL | grep -v ^#name |grep -v root | cut -f1 -d: | while read NAME;
do
if [ `lsuser -f $NAME | grep id | cut -f2 -d=` -lt 200 ] > /dev/null 2>&1;
then
echo $NAME >> /etc/ftpusers
fi
done
:
CIS_COMMANDS

setting 6.2.1 all review 'Ensure at is restricted to authorized users' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/bin/rm /var/adm/cron/at.deny

print "root\nadm" > /var/adm/cron/at.allow
:
CIS_COMMANDS

setting 6.2.2 all review 'Ensure access to crontab is configured' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/bin/rm /var/adm/cron/cron.deny

print "root\nadm" > /var/adm/cron/cron.allow
:
CIS_COMMANDS

setting 8.2.1 all review 'Ensure syslog local logging is configured' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf "auth.info\t\t/var/log/syslog/auth.log rotate time 1d files 30 compress\n" >> /etc/syslog.conf

/usr/bin/touch /var/log/syslog/auth.log
/usr/bin/chown root:system /var/log/syslog/auth.log
/usr/bin/chmod u=rw,go= /var/log/syslog/auth.log

printf "*.info;auth.none\t/var/log/syslog/info.log rotate time 1d files 30 compress\n" >> /etc/syslog.conf

/usr/bin/touch /var/log/syslog/info.log
/usr/bin/chown root:system /var/log/syslog/info.log
/usr/bin/chmod u=rw,g=r,o= /var/log/syslog/info.log

refresh -s syslogd
:
CIS_COMMANDS

setting 8.2.3 all ready 'Ensure syslog is not configured to receive logs from a remote client' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chssys -s syslogd -a "-r"

/usr/bin/stopsrc -s syslogd
/usr/bin/startsrc -s syslogd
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
