#!/usr/bin/env bash
# CIS Amazon Linux 2023 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_amazon_linux_2023_stig_v1.sh                             list the settings, change nothing
#   ./cat2_amazon_linux_2023_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_amazon_linux_2023_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_amazon_linux_2023_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_amazon_linux_2023_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_amazon_linux_2023_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_amazon_linux_2023_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='amzn'; WANT_VERSION='2023'
NAME='cat2_amazon_linux_2023_stig_v1'; PRODUCT='Amazon Linux 2023 STIG'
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

TOTAL=121; seen=0; LIVE=0; CLEAR=""; COLS=80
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

check_for <<'CIS_CHECK'
cis_pkg present system-release
CIS_CHECK
setting 1.2 all review 'AZLX-23-000110 Amazon Linux 2023 must ensure cryptographic verification of vendor software packages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo dnf install -y system-release
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled systemd-journald
cis_svc running systemd-journald
CIS_CHECK
setting 1.7 all ready 'AZLX-23-000135 Amazon Linux 2023 systemd-journald service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now systemd-journald
:
CIS_COMMANDS

setting 1.8 all review 'AZLX-23-000200 Amazon Linux 2023 must restrict access to the kernel message buffer. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.9 all review 'AZLX-23-000205 Amazon Linux 2023 must prevent kernel profiling by nonprivileged users. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.10 all review 'AZLX-23-000210 Amazon Linux 2023 must restrict exposed kernel pointer addresses access. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.unprivileged_bpf_disabled 1
CIS_CHECK
setting 1.11 all ready 'AZLX-23-000215 Amazon Linux 2023 must disable access to network bpf system call from nonprivileged processes. (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.unprivileged_bpf_disabled = 1"

sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.yama.ptrace_scope 1
CIS_CHECK
setting 1.12 all ready 'AZLX-23-000220 Amazon Linux 2023 must restrict usage of ptrace to descendant processes. (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.yama.ptrace_scope = 1"

sysctl --system
:
CIS_COMMANDS

setting 1.13 all review 'AZLX-23-000225 Amazon Linux 2023 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent sendmail
CIS_CHECK
setting 1.15 all review 'AZLX-23-000305 Amazon Linux 2023 must not have the sendmail package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove sendmail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nfs-utils
CIS_CHECK
setting 1.16 all review 'AZLX-23-000310 Amazon Linux 2023 must not have the nfs-utils package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove nfs-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent telnet-server
CIS_CHECK
setting 1.17 all review 'AZLX-23-000315 Amazon Linux 2023 must not have the telnet-server package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove telnet-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gssproxy
CIS_CHECK
setting 1.18 all review 'AZLX-23-000320 Amazon Linux 2023 must not have the gssproxy package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove gssproxy
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 1.19 all ready 'AZLX-23-001000 Amazon Linux 2023 must have the sudo package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y sudo
:
CIS_COMMANDS

setting 1.22 all review 'AZLX-23-001015 Amazon Linux 2023 must require users to reauthenticate for privilege escalation. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.23 all review 'AZLX-23-001020 Amazon Linux 2023 must require users to provide a password for privilege escalation. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/NOPASSWD/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audit
CIS_CHECK
setting 1.24 all review 'AZLX-23-001025 Amazon Linux 2023 must have the audit package installed. (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo dnf install -y audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled auditd.service
cis_svc running auditd.service
CIS_CHECK
setting 1.25 all ready 'AZLX-23-001030 Amazon Linux 2023 must produce audit records containing information to establish what type of events occurred. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd.service
sudo systemctl start auditd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audispd-plugins
CIS_CHECK
setting 1.26 all ready 'AZLX-23-001035 Amazon Linux 2023 audispd-plugins package must be installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y audispd-plugins
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 1.27 all ready 'AZLX-23-001040 Amazon Linux 2023 must have the rsyslog package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rsyslog

sudo systemctl enable --now rsyslog
:
CIS_COMMANDS

setting 1.28 all ready 'AZLX-23-001045 Amazon Linux 2023 must monitor remote access methods. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo yum install -y rsyslog

sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present chrony
CIS_CHECK
setting 1.29 all ready 'AZLX-23-001050 Amazon Linux 2023 must have the chrony package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y chrony
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled chronyd
cis_svc running chronyd
CIS_CHECK
setting 1.30 all ready 'AZLX-23-001055 Amazon Linux 2023 chronyd service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now chronyd
:
CIS_COMMANDS

setting 1.31 all ready 'AZLX-23-001060 Amazon Linux 2023 must have the Advanced Intrusion Detection Environment (AIDE) package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y aide

sudo /usr/sbin/aide --init

sudo /usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.32 all ready 'AZLX-23-001065 Amazon Linux 2023 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.daily/aide
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld
CIS_CHECK
setting 1.34 all ready 'AZLX-23-001075 Amazon Linux 2023 must have the firewalld package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y firewalld
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 1.35 all review 'AZLX-23-001080 Amazon Linux 2023 must have the firewalld servicew active. (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now firewalld
:
CIS_COMMANDS

setting 1.36 all review 'AZLX-23-001085 Amazon Linux 2023 must be configured to disable nonessential capabilities. (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --permanent --add-port=port_number/tcp

sudo firewall-cmd --permanent --add-service=service_name
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present s-nail
CIS_CHECK
setting 1.38 all ready 'AZLX-23-001095 Amazon Linux 2023 must have the s-nail package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y s-nail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libreswan
CIS_CHECK
setting 1.39 all ready 'AZLX-23-001105 Amazon Linux 2023 must have the libreswan package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y libreswan
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils
CIS_CHECK
setting 1.40 all ready 'AZLX-23-001110 Amazon Linux 2023 must have the policycoreutils package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y policycoreutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pcsc-lite
CIS_CHECK
setting 1.41 all ready 'AZLX-23-001115 Amazon Linux 2023 must have the pcsc-lite package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y pcsc-lite
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog-openssl
CIS_CHECK
setting 1.42 all ready 'AZLX-23-001120 Amazon Linux 2023 must have the packages required for encrypting off-loaded audit logs installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rsyslog-openssl
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc
CIS_CHECK
setting 1.43 all ready 'AZLX-23-001125 Amazon Linux 2023 must have the opensc package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y opensc
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssl-pkcs11
CIS_CHECK
setting 1.44 all ready 'AZLX-23-001130 Amazon Linux 2023 must have the openssl-pkcs11 package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y openssl-pkcs11
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present crypto-policies
CIS_CHECK
setting 1.47 all ready 'AZLX-23-001195 Amazon Linux 2023 must have the crypto-policies package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y crypto-policies
:
CIS_COMMANDS

setting 1.48 all review 'AZLX-23-001200 Amazon Linux 2023 SSH server must be configured to use systemwide crypto policies. (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall -y openssh-server
:
CIS_COMMANDS

setting 1.49 all ready 'AZLX-23-001205 Amazon Linux 2023 server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-2/140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server ... (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.50 all ready 'AZLX-23-001210 Amazon Linux 2023 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-2/140-3 validated cryptographic hash algorithms to protect the confidentiality of ... (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.51 all review 'AZLX-23-001215 Amazon Linux 2023 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.52 all review 'AZLX-23-001220 Amazon Linux 2023 SSH daemon must not allow Kerberos authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.54 all review 'AZLX-23-001230 Amazon Linux 2023 SSHD must accept public key authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.55 all review 'AZLX-23-001235 Amazon Linux 2023 SSHD must not allow blank passwords. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.56 all review 'AZLX-23-001240 Amazon Linux 2023 must not permit direct logons to the root account using remote access via SSH. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.57 all review 'AZLX-23-001245 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.58 all review 'AZLX-23-001250 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.62 all review 'AZLX-23-001270 Amazon Linux 2023 must implement a FIPS 140-2/140-3 compliant systemwide cryptographic policy. (Automated)' 'a file has to be edited; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sudo vi /etc/crypto-policies/policies/modules/SCOPES-AND-WILDCARDS.pmod

sudo vi /etc/crypto-policies/policies/modules/OPENSSH-SUBPOLICY.pmod

sudo vi /etc/crypto-policies/policies/modules/REQUIRE.pmod

sudo update-crypto-policies --set FIPS

sudo reboot
:
CIS_COMMANDS

setting 1.65 all ready 'AZLX-23-001285 Amazon Linux 2023 crypto policy must not be overridden. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.67 all review 'AZLX-23-001295 Amazon Linux 2023 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.68 all review 'AZLX-23-001300 Amazon Linux 2023 must implement certificate status checking for multifactor authentication. (Automated)' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"

sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.71 all review 'AZLX-23-001315 Amazon Linux 2023, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ssh-keygen -n [passphrase]
:
CIS_COMMANDS

setting 1.88 all review 'AZLX-23-002085 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.89 all review 'AZLX-23-002090 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.90 all review 'AZLX-23-002095 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.91 all review 'AZLX-23-002100 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.92 all review 'AZLX-23-002105 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.93 all review 'AZLX-23-002110 Amazon Linux 2023 must audit uses of the "execve" system call. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.94 all review 'AZLX-23-002115 Amazon Linux 2023 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.95 all review 'AZLX-23-002120 Amazon Linux 2023 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.96 all review 'AZLX-23-002125 Amazon Linux 2023 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.97 all review 'AZLX-23-002130 Amazon Linux 2023 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.98 all review 'AZLX-23-002135 Amazon Linux 2023 must audit all uses of the init_module and finit_module system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.99 all review 'AZLX-23-002140 Amazon Linux 2023 must audit all uses of the create_module system call. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.100 all review 'AZLX-23-002145 Amazon Linux 2023 must audit all uses of the kmod command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.101 all review 'AZLX-23-002150 Amazon Linux 2023 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.102 all review 'AZLX-23-002155 Amazon Linux 2023 must audit all uses of the chcon command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.103 all review 'AZLX-23-002160 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.104 all review 'AZLX-23-002165 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.105 all review 'AZLX-23-002175 Amazon Linux 2023 must audit all uses of the init command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.106 all review 'AZLX-23-002180 Amazon Linux 2023 must audit all uses of the reboot command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.107 all review 'AZLX-23-002185 Amazon Linux 2023 must audit all uses of the shutdown command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.108 all review 'AZLX-23-002190 Amazon Linux 2023 audit tools must have a mode of "0755" or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 1.109 all review 'AZLX-23-002195 Amazon Linux 2023 audit tools must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_tool]
:
CIS_COMMANDS

setting 1.110 all review 'AZLX-23-002200 Amazon Linux 2023 audit tools must be group-owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.111 all ready 'AZLX-23-002205 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd

sudo service auditd restart
:
CIS_COMMANDS

setting 1.112 all review 'AZLX-23-002210 Amazon Linux 2023 must audit all successful/unsuccessful uses of the chage command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.115 all review 'AZLX-23-002225 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${GROUP} /var/log/audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/audit
CIS_CHECK
setting 1.116 all ready 'AZLX-23-002230 Amazon Linux 2023 audit log directory must be owned by root to prevent unauthorized read access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit
:
CIS_COMMANDS

setting 1.117 all review 'AZLX-23-002235 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /var/log/audit/[audit_log_file]

sudo grep -iw log_group /etc/audit/auditd.conf

sudo chmod 0640 $log_file
sudo chmod 0440 $log_file.*

sudo chmod 0600 $log_file
sudo chmod 0400 $log_file.*
:
CIS_COMMANDS

setting 1.118 all review 'AZLX-23-002240 Amazon Linux 2023 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/audit/rules.d/audit.rules
sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.119 all review 'AZLX-23-002245 Amazon Linux 2023 must audit all uses of the sudo command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.120 all review 'AZLX-23-002250 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.121 all review 'AZLX-23-002255 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.123 all review 'AZLX-23-002265 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${GROUP} /var/log/audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/audit
CIS_CHECK
setting 1.124 all ready 'AZLX-23-002270 Amazon Linux 2023 must ensure the audit log directory be owned by root to prevent unauthorized read access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit
:
CIS_COMMANDS

setting 1.125 all review 'AZLX-23-002275 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /var/log/audit/[audit_log_file]

sudo grep -m 1 -q ^log_group /etc/audit/auditd.conf

sudo chmod 0640 $log_file
sudo chmod 0440 $log_file.*

sudo chmod 0600 $log_file
sudo chmod 0400 $log_file.*
:
CIS_COMMANDS

setting 1.126 all review 'AZLX-23-002280 Amazon Linux 2023 library directories must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [DIRECTORY]
:
CIS_COMMANDS

setting 1.127 all review 'AZLX-23-002285 Amazon Linux 2023 library directories must have mode "755" or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.128 all ready 'AZLX-23-002290 Amazon Linux 2023 library files must have mode "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' -perm /022 -exec chmod go-w {} +
:
CIS_COMMANDS

setting 1.129 all ready 'AZLX-23-002295 Amazon Linux 2023 library files must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 1.130 all ready 'AZLX-23-002300 Amazon Linux 2023 library files must be group-owned by root or a system account. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -group root -exec chown :root {} +
:
CIS_COMMANDS

setting 1.131 all review 'AZLX-23-002305 Amazon Linux 2023 library directories must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [DIRECTORY]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 1.132 all ready 'AZLX-23-002315 Amazon Linux 2023 must ensure the /var/log directory have mode "0755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 1.133 all ready 'AZLX-23-002320 Amazon Linux 2023 must ensure the /var/log directory be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log
CIS_CHECK
setting 1.134 all ready 'AZLX-23-002325 Amazon Linux 2023 must ensure the /var/log directory be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/messages
CIS_CHECK
setting 1.135 all ready 'AZLX-23-002330 Amazon Linux 2023 must ensure the /var/log/messages file have mode "0640" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/messages
CIS_CHECK
setting 1.136 all ready 'AZLX-23-002335 Amazon Linux 2023 must ensure the /var/log/messages file be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/messages
CIS_CHECK
setting 1.137 all ready 'AZLX-23-002340 Amazon Linux 2023 must ensure the /var/log/messages file be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/messages
:
CIS_COMMANDS

setting 1.138 all review 'AZLX-23-002345 Amazon Linux 2023 system commands must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.139 all review 'AZLX-23-002350 Amazon Linux 2023 system commands must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.153 all review 'AZLX-23-002415 Amazon Linux 2023 must automatically remove or disable temporary user accounts after 72 hours. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) system_account_name
:
CIS_COMMANDS

setting 1.154 all review 'AZLX-23-002420 Amazon Linux 2023 must automatically lock an account when three unsuccessful logon attempts occur. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.155 all review 'AZLX-23-002425 Amazon Linux 2023 must be able to enforce a 60-day maximum password lifetime restriction. (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -M 60 [user]
:
CIS_COMMANDS

setting 1.156 all ready 'AZLX-23-002430 Amazon Linux 2023 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.157 all review 'AZLX-23-002435 Amazon Linux 2023 must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.158 all review 'AZLX-23-002440 Amazon Linux 2023 must restrict the use of the "su" command. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
"#auth required pam_wheel.so use_uid"
sudo sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
:
CIS_COMMANDS

setting 1.162 all review 'AZLX-23-002460 Amazon Linux 2023 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.163 all review 'AZLX-23-002465 Amazon Linux 2023 must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts in 15 minutes occur. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect select sssd [--force]

sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.164 all review 'AZLX-23-002470 Amazon Linux 2023 must maintain an account lock until the locked account is released by an administrator. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.171 all ready 'AZLX-23-002500 Amazon Linux 2023 must ensure a sticky bit be set on all public directories. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find / -type d -perm -0002 ! -perm -1000 -exec chmod +t {} +
:
CIS_COMMANDS

setting 1.172 all ready 'AZLX-23-002505 Amazon Linux 2023 must ensure all world-writable directories be owned by root, sys, bin, or an application user. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find / -xdev -type d -perm -0002 ! -user root ! -uid +999 -exec chown root:root {} +
:
CIS_COMMANDS

setting 1.173 all review 'AZLX-23-002510 Amazon Linux 2023 must terminate idle user sessions. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart systemd-logind
:
CIS_COMMANDS

setting 1.174 all review 'AZLX-23-002515 Amazon Linux 2023 must enable auditing of processes that start prior to the audit daemon. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="audit=1"
:
CIS_COMMANDS

setting 1.175 all review 'AZLX-23-002520 Amazon Linux 2023 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args=audit_backlog_limit=8192
:
CIS_COMMANDS

setting 1.176 all review 'AZLX-23-002535 Amazon Linux 2023 must enable discretionary access control on hardlinks. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.177 all review 'AZLX-23-002540 Amazon Linux 2023 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled debug-shell.service
cis_svc stopped debug-shell.service
cis_svc masked debug-shell.service
cis_svc stopped debug-shell.service
CIS_CHECK
setting 1.178 all ready 'AZLX-23-002555 Amazon Linux 2023 debug-shell systemd service must be disabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now debug-shell.service
sudo systemctl mask --now debug-shell.service
:
CIS_COMMANDS

setting 1.181 all ready 'AZLX-23-002570 Amazon Linux 2023 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.daily/aide
:
CIS_COMMANDS

setting 1.182 all review 'AZLX-23-002575 Amazon Linux 2023 must prevent the loading of a new kernel for later execution. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled pcscd
cis_svc running pcscd
CIS_CHECK
setting 1.186 all ready 'AZLX-23-002595 Amazon Linux 2023 must ensure the pcscd service is active. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now pcscd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked autofs.service
cis_svc stopped autofs.service
CIS_CHECK
setting 1.187 all ready 'AZLX-23-002600 Amazon Linux 2023 file system automount function must be disabled unless required. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl mask --now autofs.service
:
CIS_COMMANDS

setting 1.192 all review 'AZLX-23-005000 Amazon Linux 2023 audit system must protect logon user identifiers (UIDs) from unauthorized change. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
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
