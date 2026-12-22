#!/usr/bin/env bash
# CIS Oracle Linux 7 Benchmark v4.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_oracle_linux_7_v4.sh                             list the settings, change nothing
#   ./l1_oracle_linux_7_v4.sh --show                      list them with their commands and checks
#   ./l1_oracle_linux_7_v4.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_oracle_linux_7_v4.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_oracle_linux_7_v4.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_oracle_linux_7_v4.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_oracle_linux_7_v4.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ol'; WANT_VERSION='7'
NAME='l1_oracle_linux_7_v4'; PRODUCT='Oracle Linux 7'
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

TOTAL=180; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 all review 'Ensure cramfs kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="cramfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
CIS_COMMANDS

setting 1.1.1.2 all review 'Ensure freevxfs kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="freevxfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
CIS_COMMANDS

setting 1.1.1.3 all review 'Ensure hfs kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="hfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
CIS_COMMANDS

setting 1.1.1.4 all review 'Ensure hfsplus kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="hfsplus" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
CIS_COMMANDS

setting 1.1.1.5 all review 'Ensure jffs2 kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="jffs2" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
CIS_COMMANDS

setting 1.1.1.8 server review 'Ensure usb-storage kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="usb-storage" # set module name
   l_mtype="drivers" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
CIS_COMMANDS

setting 1.1.2.1.1 all review 'Ensure /tmp is a separate partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec,nodev,nosuid /tmp

mount /tmp
:
CIS_COMMANDS

setting 1.1.2.1.2 all review 'Ensure nodev option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.1.3 all review 'Ensure nosuid option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.1.4 all review 'Ensure noexec option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.2.2 all review 'Ensure nodev option set on /dev/shm partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.2.2.3 all review 'Ensure nosuid option set on /dev/shm partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.2.2.4 all review 'Ensure noexec option set on /dev/shm partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.2.3.2 all review 'Ensure nodev option set on /home partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /home
:
CIS_COMMANDS

setting 1.1.2.3.3 all review 'Ensure nosuid option set on /home partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /home
:
CIS_COMMANDS

setting 1.1.2.4.2 all review 'Ensure nodev option set on /var partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var
:
CIS_COMMANDS

setting 1.1.2.4.3 all review 'Ensure nosuid option set on /var partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var
:
CIS_COMMANDS

setting 1.1.2.5.2 all review 'Ensure nodev option set on /var/tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.2.5.3 all review 'Ensure nosuid option set on /var/tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.2.5.4 all review 'Ensure noexec option set on /var/tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.2.6.2 all review 'Ensure nodev option set on /var/log partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.2.6.3 all review 'Ensure nosuid option set on /var/log partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.2.6.4 all review 'Ensure noexec option set on /var/log partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.2.7.2 all review 'Ensure nodev option set on /var/log/audit partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.2.7.3 all review 'Ensure nosuid option set on /var/log/audit partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.2.7.4 all review 'Ensure noexec option set on /var/log/audit partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.2.2 all review 'Ensure gpgcheck is globally activated (Automated)' 'the next step depends on what the command shows; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sed -i 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' /etc/yum.conf

find /etc/yum.repos.d/ -name "*.repo" -exec echo "Checking:" {} \; -exec sed -ri 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' {} \;
:
CIS_COMMANDS

setting 1.2.5 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
yum update
:
CIS_COMMANDS

setting 1.3.1 all review 'Ensure bootloader password is set (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-setpassword
Enter password: <password>
Confirm password: <password>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
[ ! -e /boot/grub2/grub.cfg ] || cis_owner root root /boot/grub2/grub.cfg
[ ! -e /boot/grub2/grub.cfg ] || cis_mode u-x,go-rwx /boot/grub2/grub.cfg
[ ! -e /boot/grub2/grubenv ] || cis_owner root root /boot/grub2/grubenv
[ ! -e /boot/grub2/grubenv ] || cis_mode u-x,go-rwx /boot/grub2/grubenv
[ ! -e /boot/grub2/user.cfg ] || cis_owner root root /boot/grub2/user.cfg
[ ! -e /boot/grub2/user.cfg ] || cis_mode u-x,go-rwx /boot/grub2/user.cfg
CIS_CHECK
setting 1.3.2 all review 'Ensure permissions on bootloader config are configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
[ -f /boot/grub2/grub.cfg ] && chown root:root /boot/grub2/grub.cfg
[ -f /boot/grub2/grub.cfg ] && chmod u-x,go-rwx /boot/grub2/grub.cfg
[ -f /boot/grub2/grubenv ] && chown root:root /boot/grub2/grubenv
[ -f /boot/grub2/grubenv ] && chmod u-x,go-rwx /boot/grub2/grubenv
[ -f /boot/grub2/user.cfg ] && chown root:root /boot/grub2/user.cfg
[ -f /boot/grub2/user.cfg ] && chmod u-x,go-rwx /boot/grub2/user.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.randomize_va_space = 2"
cis_sysctl kernel.randomize_va_space 2
CIS_CHECK
setting 1.4.1 all ready 'Ensure address space layout randomization (ASLR) is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.randomize_va_space = 2"

sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.yama.ptrace_scope = 1"
cis_sysctl kernel.yama.ptrace_scope 1
CIS_CHECK
setting 1.4.2 all ready 'Ensure ptrace_scope is restricted (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.yama.ptrace_scope = 1"

sysctl -w kernel.yama.ptrace_scope=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libselinux
CIS_CHECK
setting 1.5.1.1 all ready 'Ensure SELinux is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y libselinux
:
CIS_COMMANDS

setting 1.5.1.2 all review 'Ensure SELinux is not disabled in bootloader configuration (Automated)' 'it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/\s*(selinux|enforcing)=0\s*//g' /etc/default/grub
:
CIS_COMMANDS

setting 1.5.1.4 all review 'Ensure the SELinux mode is not disabled (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
setenforce 1

setenforce 0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent mcstrans
CIS_CHECK
setting 1.5.1.7 all review 'Ensure the MCS Translation Service (mcstrans) is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y mcstrans
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent setroubleshoot
CIS_CHECK
setting 1.5.1.8 server review 'Ensure SETroubleshoot is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y setroubleshoot
:
CIS_COMMANDS

setting 1.6.1 all review 'Ensure message of the day is configured properly (Automated)' 'it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
rm /etc/motd
:
CIS_COMMANDS

setting 1.6.2 all ready 'Ensure local login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.6.3 all ready 'Ensure remote login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.6.4 all review 'Ensure access to /etc/motd is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/motd)
chmod u-x,go-wx $(readlink -e /etc/motd)

rm /etc/motd
:
CIS_COMMANDS

setting 1.6.5 all ready 'Ensure access to /etc/issue is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue)
chmod u-x,go-wx $(readlink -e /etc/issue)
:
CIS_COMMANDS

setting 1.6.6 all ready 'Ensure access to /etc/issue.net is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue.net)
chmod u-x,go-wx $(readlink -e /etc/issue.net)
:
CIS_COMMANDS

setting 1.7.2 all review 'Ensure GDM login banner is configured (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n - Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   if [ -n "$l_pkgoutput" ]; then
      l_gdmprofile="gdm" # Set this to desired profile name IaW Local site policy
      l_bmessage="'Authorized uses only. All activity may be monitored and reported'" # Set to desired banner message
      if [ ! -f "/etc/dconf/profile/$l_gdmprofile" ]; then
         echo "Creating profile \"$l_gdmprofile\""
         echo -e "user-db:user\nsystem-db:$l_gdmprofile\nfile-db:/usr/share/$l_gdmprofile/greeter-dconf-defaults" > /etc/dconf/profile/$l_gdmprofile
      fi
      if [ ! -d "/etc/dconf/db/$l_gdmprofile.d/" ]; then
         echo "Creating dconf database directory \"/etc/dconf/db/$l_gdmprofile.d/\""
         mkdir /etc/dconf/db/$l_gdmprofile.d/
      fi
      if ! grep -Piq '^\h*banner-message-enable\h*=\h*true\b' /etc/dconf/db/$l_gdmprofile.d/*;
then
         echo "creating gdm keyfile for machine-wide settings"
         if ! grep -Piq -- '^\h*banner-message-enable\h*=\h*' /etc/dconf/db/$l_gdmprofile.d/*;
then
            l_kfile="/etc/dconf/db/$l_gdmprofile.d/01-banner-message"
            echo -e "\n[org/gnome/login-screen]\nbanner-message-enable=true" >> "$l_kfile"
         else
            l_kfile="$(grep -Pil -- '^\h*banner-message-enable\h*=\h*' /etc/dconf/db/$l_gdmprofile.d/*)"
            ! grep -Pq '^\h*\[org\/gnome\/login-screen\]' "$l_kfile" && sed -ri '/^\s*banner-message-enable/ i\[org/gnome/login-screen]' "$l_kfile"
            ! grep -Pq '^\h*banner-message-enable\h*=\h*true\b' "$l_kfile" && sed -ri 's/^\s*(banner-message-enable\s*=\s*)(\S+)(\s*.*$)/\1true \3//' "$l_kfile"
 #           sed -ri '/^\s*\[org\/gnome\/login-screen\]/ a\\nbanner-message-enable=true' "$l_kfile"
         fi
      fi
      if ! grep -Piq "^\h*banner-message-text=[\'\"]+\S+" "$l_kfile"; then
         sed -ri "/^\s*banner-message-enable/ a\banner-message-text=$l_bmessage" "$l_kfile"
      fi
      dconf update
   else
      echo -e "\n\n - GNOME Desktop Manager isn't installed\n - Recommendation is Not Applicable\n - No remediation required\n"
   fi
}

yum remove -y gdm
CIS_COMMANDS

setting 1.7.3 all review 'Ensure GDM disable-user-list option is enabled (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_gdmprofile="gdm"
   if [ ! -f "/etc/dconf/profile/$l_gdmprofile" ]; then
      echo "Creating profile \"$l_gdmprofile\""
      echo -e "user-db:user\nsystem-db:$l_gdmprofile\nfile-db:/usr/share/$l_gdmprofile/greeter-dconf-defaults" > /etc/dconf/profile/$l_gdmprofile
   fi
   if [ ! -d "/etc/dconf/db/$l_gdmprofile.d/" ]; then
      echo "Creating dconf database directory \"/etc/dconf/db/$l_gdmprofile.d/\""
      mkdir /etc/dconf/db/$l_gdmprofile.d/
   fi
   if ! grep -Piq '^\h*disable-user-list\h*=\h*true\b' /etc/dconf/db/$l_gdmprofile.d/*; then
      echo "creating gdm keyfile for machine-wide settings"
      if ! grep -Piq -- '^\h*\[org\/gnome\/login-screen\]' /etc/dconf/db/$l_gdmprofile.d/*; then
         echo -e "\n[org/gnome/login-screen]\n# Do not show the user list\ndisable-user-list=true" >> /etc/dconf/db/$l_gdmprofile.d/00-login-screen
      else
         sed -ri '/^\s*\[org\/gnome\/login-screen\]/ a\# Do not show the user list\ndisable-user-list=true' $(grep -Pil -- '^\h*\[org\/gnome\/login-screen\]' /etc/dconf/db/$l_gdmprofile.d/*)
      fi
   fi
   dconf update
}

yum remove -y gdm
CIS_COMMANDS

setting 1.7.4 all review 'Ensure GDM screen locks when the user is idle (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
echo -e '\nuser-db:user\nsystem-db:local' >> /etc/dconf/profile/user

mkdir /etc/dconf/db/local.d

#!/usr/bin/env bash
{
   l_key_file="/etc/dconf/db/local.d/00-screensaver"
   l_idmv="900" # Set max value for idle-delay in seconds (between 1 and 900)
   l_ldmv="5" # Set max value for lock-delay in seconds (between 0 and 5)
   {
      echo '# Specify the dconf path'
      echo '[org/gnome/desktop/session]'
      echo ''
      echo '# Number of seconds of inactivity before the screen goes blank'
      echo '# Set to 0 seconds if you want to deactivate the screensaver.'
      echo "idle-delay=uint32 $l_idmv"
      echo ''
      echo '# Specify the dconf path'
      echo '[org/gnome/desktop/screensaver]'
      echo ''
      echo '# Number of seconds after the screen is blank before locking the screen'
      echo "lock-delay=uint32 $l_ldmv"
   } > "$l_key_file"
}

dconf update
:
CIS_COMMANDS

setting 1.7.5 all review 'Ensure GDM screen locks cannot be overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      # Look for idle-delay to determine profile in use, needed for remaining tests
      l_kfd="/etc/dconf/db/$(grep -Psril '^\h*idle-delay\h*=\h*uint32\h+\d+\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      # Look for lock-delay to determine profile in use, needed for remaining tests
      l_kfd2="/etc/dconf/db/$(grep -Psril '^\h*lock-delay\h*=\h*uint32\h+\d+\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Prilq '^\h*\/org\/gnome\/desktop\/session\/idle-delay\b' "$l_kfd"; then
            echo " - \"idle-delay\" is locked in \"$(grep -Pril '^\h*\/org\/gnome\/desktop\/session\/idle-delay\b' "$l_kfd")\""
         else
            echo "creating entry to lock \"idle-delay\""
            [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir "$l_kfd"/locks
            {
               echo -e '\n# Lock desktop screensaver idle-delay setting'
               echo '/org/gnome/desktop/session/idle-delay'
            } >> "$l_kfd"/locks/00-screensaver
         fi
      else
         echo -e " - \"idle-delay\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
      fi
      if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Prilq '^\h*\/org\/gnome\/desktop\/screensaver\/lock-delay\b' "$l_kfd2"; then
            echo " - \"lock-delay\" is locked in \"$(grep -Pril '^\h*\/org\/gnome\/desktop\/screensaver\/lock-delay\b' "$l_kfd2")\""
         else
            echo "creating entry to lock \"lock-delay\""
            [ ! -d "$l_kfd2"/locks ] && echo "creating directory $l_kfd2/locks" && mkdir "$l_kfd2"/locks
            {
               echo -e '\n# Lock desktop screensaver lock-delay setting'
               echo '/org/gnome/desktop/screensaver/lock-delay'
            } >> "$l_kfd2"/locks/00-screensaver
         fi
      else
         echo -e " - \"lock-delay\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
      fi
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}

dconf update
CIS_COMMANDS

setting 1.7.6 server review 'Ensure GDM automatic mounting of removable media is disabled (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_pkgoutput=""
   l_gpname="local" # Set to desired dconf profile name (default is local)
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
      [ -z "$l_kfile" ] && l_kfile="/etc/dconf/db/$l_gpname.d/00-media-automount"
      # Check if profile file exists
      if grep -Pq -- "^\h*system-db:$l_gpname\b" /etc/dconf/profile/*; then
         echo -e "\n - dconf database profile exists in: \"$(grep -Pl --"^\h*system-db:$l_gpname\b" /etc/dconf/profile/*)\""
      else
         if [ ! -f "/etc/dconf/profile/user" ]; then
            l_gpfile="/etc/dconf/profile/user"
         else
            l_gpfile="/etc/dconf/profile/user2"
         fi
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
         sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautomount-open=false' "$l_kfile"
      fi
      # check automount setting
      if grep -Pqs -- '^\h*automount\h*=\h*false\b' "$l_kfile"; then
         echo " - \"automount\" is set to false in: \"$l_kfile\""
      else
         echo " - creating \"automount\" entry in \"$l_kfile\""
         ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
         sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautomount=false' "$l_kfile"
      fi
      # update dconf database
      dconf update
   else
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}

yum remove -y gdm
CIS_COMMANDS

setting 1.7.7 server review 'Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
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
         echo -e " - \"automount\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM automatic mounting of removable media is disabled\" and follow this Recommendation again"
      fi
      if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/automount-open\b' "$l_kfd2";
then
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

setting 1.7.8 all review 'Ensure GDM autorun-never is enabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_pkgoutput="" l_output="" l_output2=""
   l_gpname="local" # Set to desired dconf profile name (default is local)
   # Check if GNOME Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space separated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n -Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   echo -e "$l_pkgoutput"
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      echo -e "$l_pkgoutput"
      # Look for existing settings and set variables if they exist
      l_kfile="$(grep -Prils -- '^\h*autorun-never\b' /etc/dconf/db/*.d)"
      # Set profile name based on dconf db directory ({PROFILE_NAME}.d)
      if [ -f "$l_kfile" ]; then
         l_gpname="$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile")"
         echo " - updating dconf profile name to \"$l_gpname\""
      fi
      [ ! -f "$l_kfile" ] && l_kfile="/etc/dconf/db/$l_gpname.d/00-media-autorun"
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
      # check autorun-never setting
      if grep -Pqs -- '^\h*autorun-never\h*=\h*true\b' "$l_kfile"; then
         echo " - \"autorun-never\" is set to true in: \"$l_kfile\""
      else
         echo " - creating or updating \"autorun-never\" entry in \"$l_kfile\""
         if grep -Psq -- '^\h*autorun-never' "$l_kfile"; then
            sed -ri 's/(^\s*autorun-never\s*=\s*)(\S+)(\s*.*)$/\1true \3/' "$l_kfile"
         else
            ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
            sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautorun-never=true' "$l_kfile"
         fi
      fi
   else
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
   # update dconf database
   dconf update
}
CIS_COMMANDS

setting 1.7.9 all review 'Ensure GDM autorun-never is not overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   # Check if GNOME Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space separated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      # Look for autorun to determine profile in use, needed for remaining tests
      l_kfd="/etc/dconf/db/$(grep -Psril '^\h*autorun-never\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/autorun-never\b' "$l_kfd"; then
            echo " - \"autorun-never\" is locked in \"$(grep -Pril '^\h*\/org/gnome\/desktop\/media-handling\/autorun-never\b' "$l_kfd")\""
         else
            echo " - creating entry to lock \"autorun-never\""
            [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir "$l_kfd"/locks
            {
               echo -e '\n# Lock desktop media-handling autorun-never setting'
               echo '/org/gnome/desktop/media-handling/autorun-never'
            } >> "$l_kfd"/locks/00-media-autorun
         fi
      else
         echo -e " - \"autorun-never\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM autorun-never is enabled\" and follow this Recommendation again"
      fi
      # update dconf database
      dconf update
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present chrony
CIS_CHECK
setting 2.1.1 all ready 'Ensure time synchronization is in use (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y chrony
:
CIS_COMMANDS

setting 2.1.3 all review 'Ensure chrony is not run as the root user (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl try-reload-or-restart chronyd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped autofs.service
cis_pkg absent autofs
cis_svc stopped autofs.service
cis_svc masked autofs.service
CIS_CHECK
setting 2.2.1 server review 'Ensure autofs services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop autofs.service
yum remove -y autofs

systemctl stop autofs.service
systemctl mask autofs.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped avahi-daemon.socket avahi-daemon.service
cis_pkg absent avahi
cis_svc stopped avahi-daemon.socket avahi-daemon.service
cis_svc masked avahi-daemon.socket avahi-daemon.service
CIS_CHECK
setting 2.2.2 server review 'Ensure avahi daemon services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daemon.socket avahi-daemon.service
yum remove -y avahi

systemctl stop avahi-daemon.socket avahi-daemon.service
systemctl mask avahi-daemon.socket avahi-daemon.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped dhcpd.service dhcpd6.service
cis_pkg absent dhcp
cis_svc stopped dhcpd.service dhcpd6.service
cis_svc masked dhcpd.service dhcpd6.service
CIS_CHECK
setting 2.2.3 all review 'Ensure dhcp server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dhcpd.service dhcpd6.service
yum remove -y dhcp

systemctl stop dhcpd.service dhcpd6.service
systemctl mask dhcpd.service dhcpd6.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped named.service
cis_pkg absent bind
cis_svc stopped named.service
cis_svc masked named.service
CIS_CHECK
setting 2.2.4 all review 'Ensure dns server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop named.service
yum remove -y bind

systemctl stop named.service
systemctl mask named.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped dnsmasq.service
cis_pkg absent dnsmasq
cis_svc stopped dnsmasq.service
cis_svc masked dnsmasq.service
CIS_CHECK
setting 2.2.5 all review 'Ensure dnsmasq services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dnsmasq.service
yum remove -y dnsmasq

systemctl stop dnsmasq.service
systemctl mask dnsmasq.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped smb.service
cis_pkg absent samba
cis_svc stopped smb.service
cis_svc masked smb.service
CIS_CHECK
setting 2.2.6 all review 'Ensure samba file server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop smb.service
yum remove -y samba

systemctl stop smb.service
systemctl mask smb.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped vsftpd.service
cis_pkg absent vsftpd
cis_svc stopped vsftpd.service
cis_svc masked vsftpd.service
CIS_CHECK
setting 2.2.7 all review 'Ensure ftp server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop vsftpd.service
yum remove -y vsftpd

systemctl stop vsftpd.service
systemctl mask vsftpd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped dovecot.socket dovecot.service cyrus-imapd.service
cis_pkg absent dovecot cyrus-imapd
cis_svc stopped dovecot.socket dovecot.service cyrus-imapd.service
cis_svc masked dovecot.socket dovecot.service cyrus-imapd.service
CIS_CHECK
setting 2.2.8 all review 'Ensure message access server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
yum remove -y dovecot cyrus-imapd

systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
systemctl mask dovecot.socket dovecot.service cyrus-imapd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped nfs-server.service
cis_pkg absent nfs-utils
cis_svc stopped nfs-server.service
cis_svc masked nfs-server.service
CIS_CHECK
setting 2.2.9 all review 'Ensure network file system services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop nfs-server.service
yum remove -y nfs-utils

systemctl stop nfs-server.service
systemctl mask nfs-server.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped ypserv.service
cis_pkg absent ypserv
cis_svc stopped ypserv.service
cis_svc masked ypserv.service
CIS_CHECK
setting 2.2.10 all review 'Ensure nis server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop ypserv.service
yum remove -y ypserv

systemctl stop ypserv.service
systemctl mask ypserv.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped cups.socket cups.service
cis_pkg absent cups
cis_svc stopped cups.socket cups.service
cis_svc masked cups.socket cups.service
CIS_CHECK
setting 2.2.11 server review 'Ensure print server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop cups.socket cups.service
yum remove -y cups

systemctl stop cups.socket cups.service
systemctl mask cups.socket cups.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped rpcbind.socket rpcbind.service
cis_pkg absent rpcbind
cis_svc stopped rpcbind.socket rpcbind.service
cis_svc masked rpcbind.socket rpcbind.service
CIS_CHECK
setting 2.2.12 all review 'Ensure rpcbind services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop rpcbind.socket rpcbind.service
yum remove -y rpcbind

systemctl stop rpcbind.socket rpcbind.service
systemctl mask rpcbind.socket rpcbind.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped rsyncd.socket rsyncd.service
cis_pkg absent rsync
cis_svc stopped rsyncd.socket rsyncd.service
cis_svc masked rsyncd.socket rsyncd.service
CIS_CHECK
setting 2.2.13 all review 'Ensure rsync services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop rsyncd.socket rsyncd.service
yum remove -y rsync

systemctl stop rsyncd.socket rsyncd.service
systemctl mask rsyncd.socket rsyncd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped snmpd.service
cis_pkg absent net-snmp
cis_svc stopped snmpd.service
cis_svc masked snmpd.service
CIS_CHECK
setting 2.2.14 all review 'Ensure snmp services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop snmpd.service
yum remove -y net-snmp

systemctl stop snmpd.service
systemctl mask snmpd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped telnet.socket
cis_pkg absent telnet-server
cis_svc stopped telnet.socket
cis_svc masked telnet.socket
CIS_CHECK
setting 2.2.15 all review 'Ensure telnet server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop telnet.socket
yum remove -y telnet-server

systemctl stop telnet.socket
systemctl mask telnet.socket
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped tftp.socket tftp.service
cis_pkg absent tftp-server
cis_svc stopped tftp.socket tftp.service
cis_svc masked tftp.socket tftp.service
CIS_CHECK
setting 2.2.16 all review 'Ensure tftp server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop tftp.socket tftp.service
yum remove -y tftp-server

systemctl stop tftp.socket tftp.service
systemctl mask tftp.socket tftp.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped squid.service
cis_pkg absent squid
cis_svc stopped squid.service
cis_svc masked squid.service
CIS_CHECK
setting 2.2.17 all review 'Ensure web proxy server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop squid.service
yum remove -y squid

systemctl stop squid.service
systemctl mask squid.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped httpd.socket httpd.service nginx.service
cis_pkg absent httpd nginx
cis_svc stopped httpd.socket httpd.service nginx.service
cis_svc masked httpd.socket httpd.service nginx.service
CIS_CHECK
setting 2.2.18 all review 'Ensure web server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop httpd.socket httpd.service nginx.service
yum remove -y httpd nginx

systemctl stop httpd.socket httpd.service nginx.service
systemctl mask httpd.socket httpd.service nginx.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped xinetd.service
cis_pkg absent xinetd
cis_svc stopped xinetd.service
cis_svc masked xinetd.service
CIS_CHECK
setting 2.2.19 all review 'Ensure xinetd services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop xinetd.service
yum remove -y xinetd

systemctl stop xinetd.service
systemctl mask xinetd.service
:
CIS_COMMANDS

setting 2.2.21 all review 'Ensure mail transfer agents are configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

setting 2.2.22 all review 'Ensure only approved services are listening on a network interface (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop <service_name>.socket <service_name>.service
yum remove -y <package_name>

systemctl stop <service_name>.socket <service_name>.service
systemctl mask <service_name>.socket <service_name>.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ftp
CIS_CHECK
setting 2.3.1 all review 'Ensure ftp client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y ftp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ypbind
CIS_CHECK
setting 2.3.3 all review 'Ensure nis client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y ypbind
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent telnet
CIS_CHECK
setting 2.3.4 all review 'Ensure telnet client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y telnet
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tftp
CIS_CHECK
setting 2.3.5 all review 'Ensure tftp client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y tftp
:
CIS_COMMANDS

setting 3.1.2 server review 'Ensure wireless interfaces are disabled (Automated)' 'a long script had wrapped lines; it turns off Wi-Fi' <<'CIS_COMMANDS'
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

check_for <<'CIS_CHECK'
cis_svc stopped bluetooth.service
cis_pkg absent bluez
cis_svc stopped bluetooth.service
cis_svc masked bluetooth.service
CIS_CHECK
setting 3.1.3 server review 'Ensure bluetooth services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop bluetooth.service
yum remove -y bluez

systemctl stop bluetooth.service
systemctl mask bluetooth.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.ip_forward = 0"
cis_sysctl net.ipv4.ip_forward 0
cis_has_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.forwarding = 0"
cis_sysctl net.ipv6.conf.all.forwarding 0
CIS_CHECK
setting 3.3.1 all review 'Ensure ip forwarding is disabled (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.ip_forward = 0"

{
   sysctl -w net.ipv4.ip_forward=0
   sysctl -w net.ipv4.route.flush=1
}

cis_add_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.forwarding = 0"

{
   sysctl -w net.ipv6.conf.all.forwarding=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.send_redirects = 0" "net.ipv4.conf.default.send_redirects = 0"
cis_sysctl net.ipv4.conf.all.send_redirects 0
cis_sysctl net.ipv4.conf.default.send_redirects 0
CIS_CHECK
setting 3.3.2 all review 'Ensure packet redirect sending is disabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.send_redirects = 0" "net.ipv4.conf.default.send_redirects = 0"

{
   sysctl -w net.ipv4.conf.all.send_redirects=0
   sysctl -w net.ipv4.conf.default.send_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.icmp_ignore_bogus_error_responses = 1"
cis_sysctl net.ipv4.icmp_ignore_bogus_error_responses 1
CIS_CHECK
setting 3.3.3 all review 'Ensure bogus icmp responses are ignored (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.icmp_ignore_bogus_error_responses = 1"

{
   sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.icmp_echo_ignore_broadcasts = 1"
cis_sysctl net.ipv4.icmp_echo_ignore_broadcasts 1
CIS_CHECK
setting 3.3.4 all review 'Ensure broadcast icmp requests are ignored (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.icmp_echo_ignore_broadcasts = 1"

{
   sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.accept_redirects = 0" "net.ipv4.conf.default.accept_redirects = 0"
cis_sysctl net.ipv4.conf.all.accept_redirects 0
cis_sysctl net.ipv4.conf.default.accept_redirects 0
cis_has_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.accept_redirects = 0" "net.ipv6.conf.default.accept_redirects = 0"
cis_sysctl net.ipv6.conf.all.accept_redirects 0
cis_sysctl net.ipv6.conf.default.accept_redirects 0
CIS_CHECK
setting 3.3.5 all review 'Ensure icmp redirects are not accepted (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.accept_redirects = 0" "net.ipv4.conf.default.accept_redirects = 0"

{
   sysctl -w net.ipv4.conf.all.accept_redirects=0
   sysctl -w net.ipv4.conf.default.accept_redirects=0
   sysctl -w net.ipv4.route.flush=1
}

cis_add_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.accept_redirects = 0" "net.ipv6.conf.default.accept_redirects = 0"

{
   sysctl -w net.ipv6.conf.all.accept_redirects=0
   sysctl -w net.ipv6.conf.default.accept_redirects=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.secure_redirects = 0" "net.ipv4.conf.default.secure_redirects = 0"
cis_sysctl net.ipv4.conf.all.secure_redirects 0
cis_sysctl net.ipv4.conf.default.secure_redirects 0
CIS_CHECK
setting 3.3.6 all review 'Ensure secure icmp redirects are not accepted (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.secure_redirects = 0" "net.ipv4.conf.default.secure_redirects = 0"

{
   sysctl -w net.ipv4.conf.all.secure_redirects=0
   sysctl -w net.ipv4.conf.default.secure_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.rp_filter = 1" "net.ipv4.conf.default.rp_filter = 1"
cis_sysctl net.ipv4.conf.all.rp_filter 1
cis_sysctl net.ipv4.conf.default.rp_filter 1
CIS_CHECK
setting 3.3.7 all review 'Ensure reverse path filtering is enabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.rp_filter = 1" "net.ipv4.conf.default.rp_filter = 1"

{
   sysctl -w net.ipv4.conf.all.rp_filter=1
   sysctl -w net.ipv4.conf.default.rp_filter=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.accept_source_route = 0" "net.ipv4.conf.default.accept_source_route = 0"
cis_sysctl net.ipv4.conf.all.accept_source_route 0
cis_sysctl net.ipv4.conf.default.accept_source_route 0
cis_has_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.accept_source_route = 0" "net.ipv6.conf.default.accept_source_route = 0"
cis_sysctl net.ipv6.conf.all.accept_source_route 0
cis_sysctl net.ipv6.conf.default.accept_source_route 0
CIS_CHECK
setting 3.3.8 all review 'Ensure source routed packets are not accepted (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.accept_source_route = 0" "net.ipv4.conf.default.accept_source_route = 0"

{
   sysctl -w net.ipv4.conf.all.accept_source_route=0
   sysctl -w net.ipv4.conf.default.accept_source_route=0
   sysctl -w net.ipv4.route.flush=1
}

cis_add_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.accept_source_route = 0" "net.ipv6.conf.default.accept_source_route = 0"

{
   sysctl -w net.ipv6.conf.all.accept_source_route=0
   sysctl -w net.ipv6.conf.default.accept_source_route=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.log_martians = 1" "net.ipv4.conf.default.log_martians = 1"
cis_sysctl net.ipv4.conf.all.log_martians 1
cis_sysctl net.ipv4.conf.default.log_martians 1
CIS_CHECK
setting 3.3.9 all review 'Ensure suspicious packets are logged (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.conf.all.log_martians = 1" "net.ipv4.conf.default.log_martians = 1"

{
   sysctl -w net.ipv4.conf.all.log_martians=1
   sysctl -w net.ipv4.conf.default.log_martians=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.tcp_syncookies = 1"
cis_sysctl net.ipv4.tcp_syncookies 1
CIS_CHECK
setting 3.3.10 all review 'Ensure tcp syn cookies is enabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv4_sysctl.conf "net.ipv4.tcp_syncookies = 1"

{
   sysctl -w net.ipv4.tcp_syncookies=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.accept_ra = 0" "net.ipv6.conf.default.accept_ra = 0"
cis_sysctl net.ipv6.conf.all.accept_ra 0
cis_sysctl net.ipv6.conf.default.accept_ra 0
CIS_CHECK
setting 3.3.11 all review 'Ensure ipv6 router advertisements are not accepted (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-netipv6_sysctl.conf "net.ipv6.conf.all.accept_ra = 0" "net.ipv6.conf.default.accept_ra = 0"

{
   sysctl -w net.ipv6.conf.all.accept_ra=0
   sysctl -w net.ipv6.conf.default.accept_ra=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nftables
CIS_CHECK
setting 3.4.1.1 all ready 'Ensure iptables is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y nftables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nftables iptables-services
cis_svc stopped nftables.service iptables.service ip6tables.service
cis_svc masked nftables.service iptables.service ip6tables.service
cis_pkg absent firewalld iptables-services
cis_svc stopped firewalld.service iptables.service ip6tables.service
cis_svc masked firewalld.service iptables.service ip6tables.service
cis_pkg absent firewalld nftables
cis_svc stopped firewalld.service nftables.service
cis_svc masked firewalld.service nftables.service
CIS_CHECK
setting 3.4.1.2 all review 'Ensure a single firewall configuration utility is in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum remove -y nftables iptables-services

systemctl stop nftables.service iptables.service ip6tables.service
systemctl mask nftables.service iptables.service ip6tables.service

yum remove -y firewalld iptables-services

systemctl stop firewalld.service iptables.service ip6tables.service
systemctl mask firewalld.service iptables.service ip6tables.service

yum remove -y firewalld nftables

systemctl stop firewalld.service nftables.service
systemctl mask firewalld.service nftables.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld iptables
CIS_CHECK
setting 3.4.2.1 all ready 'Ensure firewalld is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y firewalld iptables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked firewalld
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 3.4.2.2 all review 'Ensure firewalld service enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask firewalld

systemctl --now enable firewalld
:
CIS_COMMANDS

setting 3.4.2.3 all review 'Ensure firewalld drops unnecessary services and ports (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --remove-service=<service>

firewall-cmd --remove-service=cockpit

firewall-cmd --remove-port=<port-number>/<port-type>

firewall-cmd --remove-port=25/tcp

firewall-cmd --runtime-to-permanent
:
CIS_COMMANDS

setting 3.4.2.4 all review 'Ensure network interfaces are assigned to appropriate zone (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --zone=<Zone NAME> --change-interface=<INTERFACE NAME>

firewall-cmd --zone=customezone --change-interface=eth0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nftables
CIS_CHECK
setting 3.4.3.1 all ready 'Ensure nftables is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y nftables
:
CIS_COMMANDS

setting 3.4.3.2 all review 'Ensure iptables are flushed with nftables (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -F

ip6tables -F
:
CIS_COMMANDS

setting 3.4.3.3 all review 'Ensure an nftables table exists (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create table inet <table name>

nft create table inet filter
:
CIS_COMMANDS

setting 3.4.3.4 all review 'Ensure nftables base chains exist (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }

nft create chain inet filter input { type filter hook input priority 0 \; }
nft create chain inet filter forward { type filter hook forward priority 0 \; }
nft create chain inet filter output { type filter hook output priority 0 \;
}
:
CIS_COMMANDS

setting 3.4.3.5 all review 'Ensure nftables loopback traffic is configured (Automated)' 'it has alternatives or conditions; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input iif lo accept
nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop

nft add rule inet filter input ip6 saddr ::1 counter drop
:
CIS_COMMANDS

setting 3.4.3.6 all review 'Ensure nftables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input ip protocol tcp ct state established accept
nft add rule inet filter input ip protocol udp ct state established accept
nft add rule inet filter input ip protocol icmp ct state established accept
nft add rule inet filter output ip protocol tcp ct state new,related,established accept
nft add rule inet filter output ip protocol udp ct state new,related,established accept
nft add rule inet filter output ip protocol icmp ct state new,related,established accept
:
CIS_COMMANDS

setting 3.4.3.7 all review 'Ensure nftables default deny firewall policy (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft chain <table family> <table name> <chain name> { policy drop \; }

nft chain inet filter input { policy drop \; }
nft chain inet filter forward { policy drop \; }
nft chain inet filter output { policy drop \; }
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked nftables.service
cis_svc enabled nftables.service
cis_svc running nftables.service
CIS_CHECK
setting 3.4.3.8 all review 'Ensure nftables service is enabled and active (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask nftables.service
systemctl --now enable nftables.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present iptables iptables-services
CIS_CHECK
setting 3.4.4.1.1 all review 'Ensure iptables packages are installed (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum install -y iptables iptables-services
:
CIS_COMMANDS

setting 3.4.4.2.1 all review 'Ensure iptables loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j DROP
:
CIS_COMMANDS

setting 3.4.4.2.2 all review 'Ensure iptables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.2.3 all review 'Ensure iptables rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.2.4 all review 'Ensure iptables default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.4.4.2.5 all review 'Ensure iptables rules are saved (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -L

service iptables save
iptables: Saving firewall rules to /etc/sysconfig/iptables:[  OK  ]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked iptables.service
cis_svc enabled iptables.service
cis_svc running iptables.service
CIS_CHECK
setting 3.4.4.2.6 all review 'Ensure iptables service is enabled and active (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask iptables.service
systemctl --now enable iptables.service
:
CIS_COMMANDS

setting 3.4.4.3.1 all review 'Ensure ip6tables loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -i lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT
ip6tables -A INPUT -s ::1 -j DROP
:
CIS_COMMANDS

setting 3.4.4.3.2 all review 'Ensure ip6tables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.3.3 all review 'Ensure ip6tables firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.3.4 all review 'Ensure ip6tables default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.4.4.3.5 all review 'Ensure ip6tables rules are saved (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -L

service ip6tables save
ip6tables: Saving firewall rules to /etc/sysconfig/ip6table[  OK  ]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked ip6tables.service
cis_svc running ip6tables.service
CIS_CHECK
setting 3.4.4.3.6 all review 'Ensure ip6tables is enabled and active (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask ip6tables.service
systemctl --now start ip6tables.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked crond
cis_svc enabled crond
cis_svc running crond
CIS_CHECK
setting 4.1.1.1 all ready 'Ensure cron daemon is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask crond
systemctl --now enable crond
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/crontab
cis_mode og-rwx /etc/crontab
CIS_CHECK
setting 4.1.1.2 all ready 'Ensure permissions on /etc/crontab are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.hourly/
cis_mode og-rwx /etc/cron.hourly/
CIS_CHECK
setting 4.1.1.3 all ready 'Ensure permissions on /etc/cron.hourly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.daily/
cis_mode og-rwx /etc/cron.daily/
CIS_CHECK
setting 4.1.1.4 all ready 'Ensure permissions on /etc/cron.daily are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily/
chmod og-rwx /etc/cron.daily/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.weekly/
cis_mode og-rwx /etc/cron.weekly/
CIS_CHECK
setting 4.1.1.5 all ready 'Ensure permissions on /etc/cron.weekly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.monthly/
cis_mode og-rwx /etc/cron.monthly/
CIS_CHECK
setting 4.1.1.6 all ready 'Ensure permissions on /etc/cron.monthly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly/
chmod og-rwx /etc/cron.monthly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.d/
cis_mode og-rwx /etc/cron.d/
CIS_CHECK
setting 4.1.1.7 all ready 'Ensure permissions on /etc/cron.d are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d/
chmod og-rwx /etc/cron.d/
:
CIS_COMMANDS

setting 4.1.1.8 all review 'Ensure crontab is restricted to authorized users (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
[ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
chown root:root /etc/cron.allow
chmod u-x,g-wx,o-rwx /etc/cron.allow

[ -e "/etc/cron.deny" ] && chown root:root /etc/cron.deny
[ -e "/etc/cron.deny" ] && chmod u-x,g-wx,o-rwx /etc/cron.deny
:
CIS_COMMANDS

setting 4.1.2.1 all review 'Ensure at is restricted to authorized users (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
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

setting 4.2.1 all review 'Ensure permissions on /etc/ssh/sshd_config are configured (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   chmod u-x,og-rwx /etc/ssh/sshd_config
   chown root:root /etc/ssh/sshd_config
   while IFS= read -r -d $'\0' l_file; do
      if [ -e "$l_file" ]; then
         chmod u-x,og-rwx "$l_file"
         chown root:root "$l_file"
      fi
   done < <(find /etc/ssh/sshd_config.d -type f -print0)
}
CIS_COMMANDS

setting 4.2.2 all review 'Ensure permissions on SSH private host key files are configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_skgn="$(grep -Po -- '^(ssh_keys|_?ssh)\b' /etc/group)" # Group designated to own openSSH keys
   l_skgid="$(awk -F: '($1 == "'"$l_skgn"'"){print $3}' /etc/group)" # Get gid of group
   if [ -n "$l_skgid" ]; then
      l_agroup="(root|$l_skgn)" && l_sgroup="$l_skgn" && l_mfix="u-x,g-wx,o-rwx"
   else
      l_agroup="root" && l_sgroup="root" && l_mfix="u-x,go-rwx"
   fi
   if command -v ssh-keygen &>/dev/null; then
      unset a_skarr && a_skarr=() # Clear and initialize array
      if [ -d /etc/ssh ]; then
         while IFS= read -r -d $'\0' l_file; do # Loop to populate array
            l_var="$(ssh-keygen -l -f 2>/dev/null "$l_file")"
            if [ -n "$l_var" ] && ! grep -Pq -- '\h+no\h+comment\b' <<< "$l_var"; then
               a_skarr+=("$(stat -Lc '%n^%#a^%U^%G^%g' "$l_file")")
            fi
         done < <(find -L /etc/ssh -xdev -type f -print0)
         if (( ${#a_skarr[@]} > 0 )); then
            while IFS="^" read -r l_file l_mode l_owner l_group l_gid; do
               l_out2=""
               [ "$l_gid" = "$l_skgid" ] && l_pmask="0137" || l_pmask="0177"
               l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
               if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
                  l_out2="$l_out2\n  - Mode: \"$l_mode\" should be mode: \"$l_maxperm\" or more restrictive\n   - Revoking excess permissions"
                  chmod "$l_mfix" "$l_file"
               fi
               if [ "$l_owner" != "root" ]; then
                  l_out2="$l_out2\n  - Owned by: \"$l_owner\" should be owned by \"root\"\n   -Changing ownership to \"root\""
                  chown root "$l_file"
               fi
               if [[ ! "$l_group" =~ $l_agroup ]]; then
                  l_out2="$l_out2\n  - Owned by group \"$l_group\" should be group owned by: \"${l_agroup//|/ or }\"\n   - Changing group ownership to \"$l_sgroup\""
                  chgrp "$l_sgroup" "$l_file"
               fi
               [ -n "$l_out2" ] && l_output2="$l_output2\n - File: \"$l_file\"$l_out2"
            done <<< "$(printf '%s\n' "${a_skarr[@]}")"
         else
            l_output="  - No private keys found in \"/etc/ssh\""
         fi
      else
         l_output="- ssh directory not found on the system"
      fi
      unset a_skarr
   else
      l_output2="  - ssh-keygen command not found\n  - manual remediation may be required"
   fi
   if [ -z "$l_output2" ]; then
      echo -e "\n- No access changes required\n"
   else
      echo -e "\n- Remediation results:\n$l_output2\n"
   fi
}
CIS_COMMANDS

setting 4.2.3 all review 'Ensure permissions on SSH public host key files are configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_skgn="$(grep -Po -- '^(ssh_keys|_?ssh)\b' /etc/group)" # Group designated to own openSSH keys
   l_skgid="$(awk -F: '($1 == "'"$l_skgn"'"){print $3}' /etc/group)" # Get gid of group
   l_mfix="u-x,go-wx"
   if command -v ssh-keygen &>/dev/null; then
      unset a_skarr && a_skarr=() # Clear and initialize array
      if [ -d /etc/ssh ]; then
         while IFS= read -r -d $'\0' l_file; do # Loop to populate array
            if grep -Pq -- '\h+no\h+comment\b' <<< "$(ssh-keygen -l -f 2>/dev/null "$l_file")";
then
               a_skarr+=("$(stat -Lc '%n^%#a^%U^%G^%g' "$l_file")")
            fi
         done < <(find -L /etc/ssh -xdev -type f -print0)
         if (( ${#a_skarr[@]} > 0 )); then
            while IFS="^" read -r l_file l_mode l_owner l_group l_gid; do
               l_out2=""
               l_pmask="0133"
               l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
               if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
                  l_out2="$l_out2\n  - Mode: \"$l_mode\" should be mode: \"$l_maxperm\" or more restrictive\n   - Revoking excess permissions"
                  chmod "$l_mfix" "$l_file"
               fi
               if [ "$l_owner" != "root" ]; then
                  l_out2="$l_out2\n  - Owned by: \"$l_owner\" should be owned by \"root\"\n   -Changing ownership to \"root\""
                  chown root "$l_file"
               fi
               if [[ ! "$l_group" =~ $l_agroup ]]; then
                  l_out2="$l_out2\n  - Owned by group \"$l_group\" should be group owned by: \"${l_agroup//|/ or }\"\n   - Changing group ownership to \"$l_sgroup\""
                  chgrp "$l_sgroup" "$l_file"
               fi
               [ -n "$l_out2" ] && l_output2="$l_output2\n - File: \"$l_file\"$l_out2"
            done <<< "$(printf '%s\n' "${a_skarr[@]}")"
         else
            l_output="  - No public keys found in \"/etc/ssh\""
         fi
      else
         l_output="- ssh directory not found on the system"
      fi
      unset a_skarr
   else
      l_output2="  - ssh-keygen command not found\n  - manual remediation may be required"
   fi
   if [ -z "$l_output2" ]; then
      echo -e "\n- No access changes required\n"
   else
      echo -e "\n- Remediation results:\n$l_output2\n"
   fi
}
CIS_COMMANDS

setting 4.2.4 all review 'Ensure sshd access is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-try-restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 4.3.1 all ready 'Ensure sudo is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y sudo
:
CIS_COMMANDS

setting 4.3.7 all review 'Ensure access to the su command is restricted (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

setting 4.4.1.1 all review 'Ensure latest version of pam is installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
yum upgrade pam
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpwquality
CIS_CHECK
setting 4.4.1.2 all ready 'Ensure libpwquality is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y libpwquality
:
CIS_COMMANDS

setting 4.4.2.2.2 all review 'Ensure password number of changed characters is configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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

setting 4.4.2.2.3 all review 'Ensure password length is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minlen\s*=\s*[0-9]+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
CIS_COMMANDS

setting 4.4.2.2.4 all review 'Ensure password complexity is configured (Manual)' 'CIS marks it as Manual; a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf '\n%s' "minclass = 4" >> /etc/security/pwquality.conf

cis_add_lines /etc/security/pwquality.conf "dcredit = -1" "ucredit = -1" "ocredit = -1" "lcredit = -1"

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

setting 4.4.2.2.5 all review 'Ensure password same consecutive characters is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxrepeat\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
CIS_COMMANDS

setting 4.4.2.2.6 all review 'Ensure password maximum sequential characters is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxsequence\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
CIS_COMMANDS

setting 4.4.2.2.7 all review 'Ensure password dictionary check is enabled (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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

setting 4.5.1.2 all review 'Ensure password expiration is 365 days or less (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 365 <user>
:
CIS_COMMANDS

setting 4.5.1.3 all review 'Ensure password expiration warning days is 7 or more (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays 7 <user>
:
CIS_COMMANDS

setting 4.5.1.4 all review 'Ensure inactive password lock is 30 days or less (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 30

chage --inactive 30 <user>
:
CIS_COMMANDS

setting 4.5.2.1 all review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 4.5.2.3 all review 'Ensure system accounts are secured (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(command -v nologin) <user>

usermod -L <user>

awk -F: '($1!~/^(root|halt|sync|shutdown|nfsnobody)$/ && ($3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' || $3 == 65534)) { print $1 }' /etc/passwd | while read user; do usermod -s $(command -v nologin) $user >/dev/null; done

awk -F: '/nologin/ {print $1}' /etc/passwd | while read user; do usermod -L $user; done
:
CIS_COMMANDS

setting 4.5.2.4 all review 'Ensure root password is set (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd root
:
CIS_COMMANDS

setting 4.5.3.3 all review 'Ensure default user umask is configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2="" l_out=""
   file_umask_chk()
   {
      if grep -Psiq -- '^\h*umask\h+(0?[0-7][2-7]7|u(=[rwx]{0,3}),g=([rx]{0,2}),o=)(\h*#.*)?$' "$l_file"; then
         l_out="$l_out\n - umask is set correctly in \"$l_file\""
      elif grep -Psiq -- '^\h*umask\h+(([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b)|([0-7][01][0-7]\b|[0-7][0-7][0-6]\b)|(u=[rwx]{1,3},)?(((g=[rx]?[rx]?w[rx]?[rx]?\b)(,o=[rwx]{1,3})?)|((g=[wrx]{1,3},)?o=[wrx]{1,3}\b)))' "$l_file"; then
         l_output2="$l_output2\n   - \"$l_file\""
      fi
   }
   while IFS= read -r -d $'\0' l_file; do
      file_umask_chk
   done < <(find /etc/profile.d/ -type f -name '*.sh' -print0)
   [ -n "$l_out" ] && l_output="$l_out"
   l_file="/etc/profile" && file_umask_chk
   l_file="/etc/bashrc" && file_umask_chk
   l_file="/etc/bash.bashrc" && file_umask_chk
   l_file="/etc/pam.d/postlogin"
   if grep -Psiq '^\h*session\h+[^#\n\r]+\h+pam_umask\.so\h+([^#\n\r]+\h+)?umask=(([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b)|([0-7][01][0-7]\b))' "$l_file"; then
      l_output2="$l_output2\n   - \"$l_file\""
   fi
   l_file="/etc/login.defs" && file_umask_chk
   l_file="/etc/default/login" && file_umask_chk
   if [ -z "$l_output2" ]; then
      echo -e " - No files contain a UMASK that is not restrictive enough\n No UMASK updates required to existing files"
   else
      echo -e "\n - UMASK is not restrictive enough in the following file(s):$l_output2\n\n- Remediation Procedure:\n - Update these files and comment out the UMASK line\n   or update umask to be \"0027\" or more restrictive"
   fi
   if [ -n "$l_output" ]; then
      echo -e "$l_output"
   else
      echo -e " - Configure UMASK in a file in the \"/etc/profile.d/\" directory ending in \".sh\"\n\n   Example Command (Hash to represent being run at a root prompt):\n\n# printf '%s\\\n' \"umask 027\" > /etc/profile.d/50-systemwide_umask.sh\n"
   fi
}
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
CIS_CHECK
setting 5.1.1.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 5.1.1.2 all review 'Ensure rsyslog service is enabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl --now enable rsyslog
:
CIS_COMMANDS

setting 5.1.1.3 all review 'Ensure journald is configured to send logs to rsyslog (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl systemctl reload-or-try-restart systemd-journald.service
:
CIS_COMMANDS

setting 5.1.1.4 all review 'Ensure rsyslog default file permissions are configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.1.1.5 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.1.1.6 all review 'Ensure rsyslog is configured to send logs to a remote log host (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.1.1.7 all review 'Ensure rsyslog is not configured to receive logs from a remote client (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present system-journal-gateway
CIS_CHECK
setting 5.1.2.1.1 all review 'Ensure systemd-journal-remote is installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
yum install -y system-journal-gateway
:
CIS_COMMANDS

setting 5.1.2.1.2 all review 'Ensure systemd-journal-remote is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journal-upload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled systemd-journal-upload.service
cis_svc running systemd-journal-upload.service
CIS_CHECK
setting 5.1.2.1.3 all review 'Ensure systemd-journal-remote is enabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl --now enable systemd-journal-upload.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked systemd-journal-remote.socket
cis_svc stopped systemd-journal-remote.socket
CIS_CHECK
setting 5.1.2.1.4 all ready 'Ensure journald is not configured to receive logs from a remote client (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now mask systemd-journal-remote.socket
:
CIS_COMMANDS

setting 5.1.2.3 all review 'Ensure journald is configured to compress large log files (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald.service
:
CIS_COMMANDS

setting 5.1.2.4 all review 'Ensure journald is configured to write logfiles to persistent disk (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald.service
:
CIS_COMMANDS

setting 5.1.2.5 all review 'Ensure journald is not configured to send logs to rsyslog (Manual)' 'CIS marks it as Manual; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl systemctl reload-or-try-restart systemd-journald.service
:
CIS_COMMANDS

setting 5.1.4 all review 'Ensure all logfiles have appropriate access configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_op2="" l_output2=""
   l_uidmin="$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"
   file_test_fix()
   {
      l_op2=""
      l_fuser="root"
      l_fgroup="root"
      if [ $(( $l_mode & $perm_mask )) -gt 0 ]; then
         l_op2="$l_op2\n  - Mode: \"$l_mode\" should be \"$maxperm\" or more restrictive\n   -Removing excess permissions"
         chmod "$l_rperms" "$l_fname"
      fi
      if [[ ! "$l_user" =~ $l_auser ]]; then
         l_op2="$l_op2\n  - Owned by: \"$l_user\" and should be owned by \"${l_auser//|/ or }\"\n - Changing ownership to: \"$l_fuser\""
         chown "$l_fuser" "$l_fname"
      fi
      if [[ ! "$l_group" =~ $l_agroup ]]; then
         l_op2="$l_op2\n  - Group owned by: \"$l_group\" and should be group owned by \"${l_agroup//|/ or }\"\n   - Changing group ownership to: \"$l_fgroup\""
         chgrp "$l_fgroup" "$l_fname"
      fi
      [ -n "$l_op2" ] && l_output2="$l_output2\n - File: \"$l_fname\" is:$l_op2\n"
   }
   unset a_file && a_file=() # clear and initialize array
   # Loop to create array with stat of files that could possibly fail one of the audits
   while IFS= read -r -d $'\0' l_file; do
      [ -e "$l_file" ] && a_file+=("$(stat -Lc '%n^%#a^%U^%u^%G^%g' "$l_file")")
   done < <(find -L /var/log -type f \( -perm /0137 -o ! -user root -o ! -group root \) -print0)
   while IFS="^" read -r l_fname l_mode l_user l_uid l_group l_gid; do
      l_bname="$(basename "$l_fname")"
      case "$l_bname" in
         lastlog | lastlog.* | wtmp | wtmp.* | wtmp-* | btmp | btmp.* | btmp-* | README)
            perm_mask='0113'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="ug-x,o-wx"
            l_auser="root"
            l_agroup="(root|utmp)"
            file_test_fix
            ;;
         secure | auth.log | syslog | messages)
            perm_mask='0137'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="u-x,g-wx,o-rwx"
            l_auser="(root|syslog)"
            l_agroup="(root|adm)"
            file_test_fix
            ;;
         SSSD | sssd)
            perm_mask='0117'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="ug-x,o-rwx"
            l_auser="(root|SSSD)"
            l_agroup="(root|SSSD)"
            file_test_fix
            ;;
         gdm | gdm3)
            perm_mask='0117'
            l_rperms="ug-x,o-rwx"
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_auser="root"
            l_agroup="(root|gdm|gdm3)"
            file_test_fix
            ;;
         *.journal | *.journal~)
            perm_mask='0137'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="u-x,g-wx,o-rwx"
            l_auser="root"
            l_agroup="(root|systemd-journal)"
            file_test_fix
            ;;
         *)
            perm_mask='0137'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="u-x,g-wx,o-rwx"
            l_auser="(root|syslog)"
            l_agroup="(root|adm)"
            if [ "$l_uid" -lt "$l_uidmin" ] && [ -z "$(awk -v grp="$l_group" -F: '$1==grp {print $4}' /etc/group)" ]; then
               if [[ ! "$l_user" =~ $l_auser ]]; then
                  l_auser="(root|syslog|$l_user)"
               fi
               if [[ ! "$l_group" =~ $l_agroup ]]; then
                  l_tst=""
                  while l_out3="" read -r l_duid; do
                     [ "$l_duid" -ge "$l_uidmin" ] && l_tst=failed
                  done <<< "$(awk -F: '$4=='"$l_gid"' {print $3}' /etc/passwd)"
                  [ "$l_tst" != "failed" ] && l_agroup="(root|adm|$l_group)"
               fi
            fi
            file_test_fix
            ;;
      esac
   done <<< "$(printf '%s\n' "${a_file[@]}")"
   unset a_file # Clear array
   # If all files passed, then we report no changes
   if [ -z "$l_output2" ]; then
      echo -e "- All files in \"/var/log/\" have appropriate permissions and ownership\n  - No changes required\n"
   else
      # print report of changes
      echo -e "\n$l_output2"
   fi
}
CIS_COMMANDS

setting 5.3.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y aide

aide --init
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
:
CIS_COMMANDS

setting 5.3.2 all review 'Ensure filesystem integrity is regularly checked (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
crontab -u root -e

chown root:root /etc/systemd/system/aidecheck.*
chmod 0644 /etc/systemd/system/aidecheck.*
systemctl daemon-reload
systemctl enable aidecheck.service
systemctl --now enable aidecheck.timer
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/passwd
cis_owner root root /etc/passwd
CIS_CHECK
setting 6.1.1 all ready 'Ensure permissions on /etc/passwd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd
chown root:root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/passwd-
cis_owner root root /etc/passwd-
CIS_CHECK
setting 6.1.2 all ready 'Ensure permissions on /etc/passwd- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd-
chown root:root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/group
cis_owner root root /etc/group
CIS_CHECK
setting 6.1.3 all ready 'Ensure permissions on /etc/group are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group
chown root:root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/group-
cis_owner root root /etc/group-
CIS_CHECK
setting 6.1.4 all ready 'Ensure permissions on /etc/group- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group-
chown root:root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/shadow
cis_mode 0000 /etc/shadow
CIS_CHECK
setting 6.1.5 all ready 'Ensure permissions on /etc/shadow are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow
chmod 0000 /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/shadow-
cis_mode 0000 /etc/shadow-
CIS_CHECK
setting 6.1.6 all ready 'Ensure permissions on /etc/shadow- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow-
chmod 0000 /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/gshadow
cis_mode 0000 /etc/gshadow
CIS_CHECK
setting 6.1.7 all ready 'Ensure permissions on /etc/gshadow are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow
chmod 0000 /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/gshadow-
cis_mode 0000 /etc/gshadow-
CIS_CHECK
setting 6.1.8 all ready 'Ensure permissions on /etc/gshadow- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow-
chmod 0000 /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/shells
cis_owner root root /etc/shells
CIS_CHECK
setting 6.1.9 all ready 'Ensure permissions on /etc/shells are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/shells
chown root:root /etc/shells
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
[ ! -e /etc/security/opasswd ] || cis_mode u-x,go-rwx /etc/security/opasswd
[ ! -e /etc/security/opasswd ] || cis_owner root root /etc/security/opasswd
[ ! -e /etc/security/opasswd.old ] || cis_mode u-x,go-rwx /etc/security/opasswd.old
[ ! -e /etc/security/opasswd.old ] || cis_owner root root /etc/security/opasswd.old
CIS_CHECK
setting 6.1.10 all ready 'Ensure permissions on /etc/security/opasswd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
[ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
[ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
[ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
:
CIS_COMMANDS

setting 6.1.11 all review 'Ensure world writable files and directories are secured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_smask='01000'
   a_path=(); a_arr=() # Initialize array
   a_path=(! -path "/run/user/*" -a ! -path "/proc/*" -a ! -path "*/containerd/*" -a ! -path "*/kubelet/pods/*" -a ! -path "/sys/kernel/security/apparmor/*" -a ! -path "/snap/*" -a ! -path "/sys/fs/cgroup/memory/*" -a ! -path "/sys/fs/selinux/*")
   while read -r l_bfs; do
      a_path+=( -a ! -path ""$l_bfs"/*")
   done < <(findmnt -Dkerno fstype,target | awk '$1 ~ /^\s*(nfs|proc|smb)/ {print $2}')
   # Populate array with files
   while IFS= read -r -d $'\0' l_file; do
      [ -e "$l_file" ] && a_arr+=("$(stat -Lc '%n^%#a' "$l_file")")
   done < <(find / \( "${a_path[@]}" \) \( -type f -o -type d \) -perm -0002 -print0 2>/dev/null)
   while IFS="^" read -r l_fname l_mode; do # Test files in the array
      if [ -f "$l_fname" ]; then # Remove excess permissions from WW files
         echo -e " - File: \"$l_fname\" is mode: \"$l_mode\"\n  - removing write permission on \"$l_fname\" from \"other\""
         chmod o-w "$l_fname"
      fi
      if [ -d "$l_fname" ]; then
         if [ ! $(( $l_mode & $l_smask )) -gt 0 ]; then # Add sticky bit
            echo -e " - Directory: \"$l_fname\" is mode: \"$l_mode\" and doesn't have the sticky bit set\n  - Adding the sticky bit"
            chmod a+t "$l_fname"
         fi
      fi
   done < <(printf '%s\n' "${a_arr[@]}")
   unset a_path; unset a_arr # Remove array
}
CIS_COMMANDS

setting 6.2.1 all review 'Ensure accounts in /etc/passwd use shadowed passwords (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pwconv
:
CIS_COMMANDS

setting 6.2.2 all review 'Ensure /etc/shadow password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
:
CIS_COMMANDS

setting 6.2.10 all review 'Ensure local interactive user home directories are configured (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output2=""
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   unset a_uarr && a_uarr=() # Clear and initialize array
   while read -r l_epu l_eph; do # Populate array with users and user home location
      a_uarr+=("$l_epu $l_eph")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_uarr[@]}" # Here if we want to look at number of users before proceeding
   [ "$l_asize " -gt "10000" ] && echo -e "\n  ** INFO **\n  - \"$l_asize\" Local interactive users found on the system\n  - This may be a long running process\n"
   while read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         l_mask='0027'
         l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
         while read -r l_own l_mode; do
            if [ "$l_user" != "$l_own" ]; then
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is owned by: \"$l_own\"\n  -  changing ownership to: \"$l_user\"\n"
               chown "$l_user" "$l_home"
            fi
            if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\" should be mode: \"$l_max\" or more restrictive\n  -  removing excess permissions\n"
               chmod g-w,o-rwx "$l_home"
            fi
         done <<< "$(stat -Lc '%U %#a' "$l_home")"
      else
         l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" Doesn't exist\n  -  Please create a home in accordance with local site policy"
      fi
   done <<< "$(printf '%s\n' "${a_uarr[@]}")"
   if [ -z "$l_output2" ]; then # If l_output2 is empty, we pass
      echo -e " - No modification needed to local interactive users home directories"
   else
      echo -e "\n$l_output2"
   fi
}
CIS_COMMANDS

setting 6.2.11 all review 'Ensure local interactive user dot files access is configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   unset a_uarr && a_uarr=() # Clear and initialize array
   while read -r l_epu l_eph; do # Populate array with users and user home location
      [[ -n "$l_epu" && -n "$l_eph" ]] && a_uarr+=("$l_epu $l_eph")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_uarr[@]}" # Here if we want to look at number of users before proceeding
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   [ "$l_asize " -gt "$l_maxsize" ] && echo -e "\n  ** INFO **\n  - \"$l_asize\" Local interactive users found on the system\n  - This may be a long running check\n"
   file_access_fix()
   {
      l_facout2=""
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         echo -e "  - File: \"$l_hdfile\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive\n   - Changing to mode \"$l_max\""
         chmod "$l_chp" "$l_hdfile"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         echo -e "  - File: \"$l_hdfile\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"\n   - Changing ownership to \"$l_user\""
         chown "$l_user" "$l_hdfile"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         echo -e "  - File: \"$l_hdfile\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"\n   - Changing group ownership to \"$l_group\""
         chgrp "$l_group" "$l_hdfile"
      fi
   }
   while read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         echo -e "\n - Checking user: \"$l_user\" home directory: \"$l_home\""
         l_group="$(id -gn "$l_user" | xargs)"
         l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hdfile; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hdfile")" in
                  .forward | .rhost )
                     echo -e "  - File: \"$l_hdfile\" exists\n   - Please investigate and manually delete \"$l_hdfile\""
                  ;;
                  .netrc )
                     l_mask='0177'
                     l_chp="u-x,go-rwx"
                     file_access_fix ;;
                  .bash_history )
                     l_mask='0177'
                     l_chp="u-x,go-rwx"
                     file_access_fix ;;
                  * )
                     l_mask='0133'
                     l_chp="u-x,go-wx"
                     file_access_fix ;;
                  esac
            done <<< "$(stat -Lc '%#a %U %G' "$l_hdfile")"
         done < <(find "$l_home" -xdev -type f -name '.*' -print0)
      fi
   done <<< "$(printf '%s\n' "${a_uarr[@]}")"
   unset a_uarr # Remove array
}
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
