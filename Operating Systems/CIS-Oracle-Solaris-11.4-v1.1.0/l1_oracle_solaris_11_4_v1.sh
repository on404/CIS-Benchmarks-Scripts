#!/usr/bin/env bash
# CIS Oracle Solaris 11.4 Benchmark v1.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_oracle_solaris_11_4_v1.sh                             list the settings, change nothing
#   ./l1_oracle_solaris_11_4_v1.sh --show                      list them with their commands and checks
#   ./l1_oracle_solaris_11_4_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_oracle_solaris_11_4_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_oracle_solaris_11_4_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_oracle_solaris_11_4_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_oracle_solaris_11_4_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='SunOS'; WANT_ID=''; WANT_VERSION=''
NAME='l1_oracle_solaris_11_4_v1'; PRODUCT='Oracle Solaris 11.4'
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

TOTAL=65; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Use the Latest Package Updates (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg update
:
CIS_COMMANDS

setting 2.1 all review 'Configure TCP Wrappers (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo "ALL: <net>/<mask>, <net/<mask>, ..." > /etc/hosts.allow

echo "ALL: ALL" >/etc/hosts.deny

inetadm -M tcp_wrappers=TRUE

inetadm -m [FMRI] tcp_wrappers=TRUE

svccfg -s rpc/bind setprop config/enable_tcpwrappers=true
svcadm refresh rpc/bind
:
CIS_COMMANDS

setting 2.2 all ready 'Disable Local-only Graphical Login Environment (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/application/graphical-login/gdm:default
:
CIS_COMMANDS

setting 2.3 all ready 'Configure sendmail Service for Local-Only Mode (Automated)' '' <<'CIS_COMMANDS'
set -e
svccfg -v -s svc:/network/smtp:sendmail setprop config/local_only=true
svcadm refresh sendmail
svcadm restart sendmail
:
CIS_COMMANDS

setting 2.4 all ready 'Disable RPC Encryption Key (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/rpc/keyserv
:
CIS_COMMANDS

setting 2.5 all ready 'Disable Generic Security Services (GSS) (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/rpc/gss
:
CIS_COMMANDS

setting 2.6 all ready 'Disable Apache Service (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/http:apache24
:
CIS_COMMANDS

setting 2.7 all ready 'Disable Kerberos TGT Expiration Warning (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/security/ktkt_warn
:
CIS_COMMANDS

setting 2.8 all review 'Disable NIS Client Services (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/nis/client

svcs -a | grep ldap | awk -F" " '{if ($1 ~ /disabled/ && $3 ~ /client/) print "LDAP Client is disabled - svc:/network/nfs/domain can be disabled.";}'

svcadm disable svc:/network/nis/domain
:
CIS_COMMANDS

setting 2.9 all review 'Disable NIS Server Services (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/nis/server

svcs -a | grep ldap | awk -F" " '{if ($1 ~ /disabled/ && $3 ~ /client/) print "LDAP Client is disabled - svc:/network/nfs/domain can be disabled.";}'

svcadm disable svc:/network/nis/domain
:
CIS_COMMANDS

setting 2.10 all ready 'Disable Removable Volume Manager (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/system/filesystem/rmvolmgr
svcadm disable svc:/network/rpc/smserver
:
CIS_COMMANDS

setting 2.11 all ready 'Disable automount Service (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/system/filesystem/autofs
:
CIS_COMMANDS

setting 2.12 all ready 'Disable Telnet Service (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/telnet
:
CIS_COMMANDS

setting 3.1 all ready 'Disable Response to Broadcast ICMPv4 Echo Request (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_echo_broadcast=0 ip
:
CIS_COMMANDS

setting 3.2 all ready 'Disable Response to ICMP Broadcast Netmask Requests (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_address_mask_broadcast=0 ip
:
CIS_COMMANDS

setting 3.3 all ready 'Enable Strong TCP Sequence Number Generation (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/TCP_STRONG_ISS=/ { $1 = "TCP_STRONG_ISS=2" }; { print }' inetinit > inetinit.CIS
mv inetinit.CIS inetinit

ipadm set-prop -p _strong_iss=2 tcp
:
CIS_COMMANDS

setting 3.4 all ready 'Disable Response to ICMP Broadcast Timestamp Requests (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_timestamp_broadcast=0 ip
:
CIS_COMMANDS

setting 3.5 all ready 'Disable Source Packet Forwarding (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _forward_src_routed=0 ipv4

ipadm set-prop -p _forward_src_routed=0 ipv6
:
CIS_COMMANDS

setting 3.6 all ready 'Disable Directed Broadcast Packet Forwarding (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _forward_directed_broadcasts=0 ip
:
CIS_COMMANDS

setting 3.7 all ready 'Enable Stack Protection (Automated)' '' <<'CIS_COMMANDS'
set -e
sxadm delcust nxheap
sxadm delcust nxstack
:
CIS_COMMANDS

setting 3.8 all ready 'Restrict Core Dumps to Protected Directory (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 700 /var/share/cores
coreadm -g /var/share/cores/core_%n_%f_%u_%g_%t_%p \
        -e log -e global -e global-setid \
        -d process -d proc-setid

coreadm -d global -d global-setid -d process -d proc-setid
:
CIS_COMMANDS

setting 3.9 all ready 'Disable Response to ICMP Timestamp Requests (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_timestamp=0 ip
:
CIS_COMMANDS

setting 3.10 all ready 'Disable Response to Multicast Echo Request (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_echo_multicast=0 ipv4

ipadm set-prop -p _respond_to_echo_multicast=0 ipv6
:
CIS_COMMANDS

setting 3.11 all ready 'Ignore ICMP Redirect Messages (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _ignore_redirect=1 ipv4

ipadm set-prop -p _ignore_redirect=1 ipv6
:
CIS_COMMANDS

setting 3.12 all ready 'Set Strict Multihoming (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _strict_dst_multihoming=1 ipv4

ipadm set-prop -p _strict_dst_multihoming=1 ipv6
:
CIS_COMMANDS

setting 3.13 all ready 'Disable ICMP Redirect Messages (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p send_redirects=off ipv4

ipadm set-prop -p send_redirects=off ipv6
:
CIS_COMMANDS

setting 3.14 all ready 'Disable TCP Reverse IP Source Routing (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _rev_src_routes=0 tcp
:
CIS_COMMANDS

setting 3.15 all ready 'Set Maximum Number of Half-open TCP Connections (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _conn_req_max_q0=4096 tcp
:
CIS_COMMANDS

setting 3.16 all ready 'Set Maximum Number of Incoming Connections (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _conn_req_max_q=1024 tcp
:
CIS_COMMANDS

setting 3.17 all review 'Disable Network Routing (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
routeadm -d ipv4-forwarding -d ipv4-routing

routeadm -d ipv6-forwarding -d ipv6-routing

routeadm -u
:
CIS_COMMANDS

setting 4.2 all ready 'Enable Auditing of Incoming Network Connections (Automated)' '' <<'CIS_COMMANDS'
set -e
cp /etc/security/audit_event /etc/security/audit_event.orig
awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_ACCEPT|AUE_CONNECT|AUE_SOCKACCEPT|AUE_SOCKCONNECT|AUE_inetd_connect/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.out
cp /etc/security/audit_event.out /etc/security/audit_event
:
CIS_COMMANDS

setting 4.3 all ready 'Enable Auditing of File Metadata Modification Events (Automated)' '' <<'CIS_COMMANDS'
set -e
awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_CHMOD|AUE_CHOWN|AUE_FCHOWN|AUE_FCHMOD|AUE_LCHOWN|AUE_ACLSET|AUE_FACLSET/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.CIS
cp /etc/security/audit_event.CIS /etc/security/audit_event
:
CIS_COMMANDS

setting 4.4 all ready 'Enable Auditing of Process and Privilege Events (Automated)' '' <<'CIS_COMMANDS'
set -e
awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_CHROOT|AUE_SETREUID|AUE_SETREGID|AUE_FCHROOT|AUE_PFEXEC|AUE_SETUID|AUE_NICE|AUE_SETGID|AUE_PRIOCNTLSYS|AUE_SETEGID|AUE_SETEUID|AUE_SETPPRIV|AUE_SETSID|AUE_SETPGID/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.CIS
cp /etc/security/audit_event.CIS /etc/security/audit_event
:
CIS_COMMANDS

setting 4.5 all review 'Configure Solaris Auditing (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
auditconfig -conf
auditconfig -setflags lo,ad,ft,ex,cis
auditconfig -setnaflags lo
auditconfig -setpolicy cnt,argv,zonename
auditconfig -setplugin audit_binfile active p_minfree=1
audit -s
rolemod -K audit_flags=lo,ad,ft,ex,cis:no root
EDITOR=ed crontab -e root << END_CRON
$
a
0 0 * * * /usr/sbin/audit -n
.
w
q
END_CRON
chown root:root /var/share/audit
chmod 750 /var/share/audit
:
CIS_COMMANDS

setting 5.1 all review 'Set Sticky Bit on World Writable Directories (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod +t [directory name]
:
CIS_COMMANDS

setting 6.1 all ready 'Disable login: Services on Serial Ports (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/system/console-login:terma
svcadm disable svc:/system/console-login:termb
:
CIS_COMMANDS

setting 6.2 all review 'Set EEPROM Security Mode and Log Failed Access (SPARC) (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
eeprom security-mode=command
eeprom security-#badlogins=0

eeprom security-mode=none

eeprom security-mode=command
:
CIS_COMMANDS

setting 6.3 all ready 'Restrict at/cron to Authorized Users (Automated)' '' <<'CIS_COMMANDS'
set -e
mv /etc/cron.deny /etc/cron.deny.cis
mv /etc/at.deny /etc/at.deny.cis
echo root > /etc/cron.allow
cp /dev/null at.allow
chown root:root cron.allow at.allow
chmod 400 cron.allow at.allow
:
CIS_COMMANDS

setting 6.4 all ready 'Set Default Screen Lock for GNOME Users (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /usr/share/X11/app-defaults
cp XScreenSaver XScreenSaver.orig
awk '/^\*timeout:/ { $2 = "0:10:00" } /^\*lockTimeout:/ { $2 = "0:00:00" } /^\*lock:/ { $2 = "True" } { print }' xScreenSaver > xScreenSaver.CIS
mv xScreenSaver.CIS xScreenSaver
:
CIS_COMMANDS

setting 6.5 all review 'Remove Autologin Capabilities from the GNOME desktop (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cp /etc/pam.d/gdm-autologin /etc/pam.d/gdm-autologin.orig
awk '{ if ( $1 ~ /auth/ || $1 ~ /account/) $1 = "#"$1 } { print };' /etc/pam.d/gdm-autologin > /etc/pam.d/gdm-autologin.CIS
cp /etc/pam.d/gdm-autologin.CIS /etc/pam.d/gdm-autologin
:
CIS_COMMANDS

setting 6.6 all ready 'Set Delay between Failed Login Attempts to 4 (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
cp login login.orig
awk '/SLEEPTIME=/ { $1 = "SLEEPTIME=4" } { print }' login > login.CIS
mv login.CIS login
:
CIS_COMMANDS

setting 6.7 all review 'Disable Rhost-based Authentication for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^IgnoreRhosts/ { $2 = "yes" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.8 all review 'Restrict FTP Use (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cd /etc/ftpd
cp ftpusers ftpusers.orig
for user in `logins -s | awk '{ print $1 }'` aiuser noaccess nobody nobody4; do
$(echo $user >> ftpusers)
done
sort -u ftpusers > ftpusers.CIS
mv ftpusers.CIS ftpusers

getent passwd | cut -f1 -d":" > /etc/ftpd/ftpusers
:
CIS_COMMANDS

setting 6.9 all review 'Disable root login for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^PermitRootLogin/ { $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.11 all review 'Blocking Authentication Using Empty/Null Passwords for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^.PermitEmptyPasswords/ { $1 = "PermitEmptyPasswords" ; $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.12 all review 'Limit Consecutive Login Attempts for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/MaxAuthTries/ { $1 = "MaxAuthTries"; $2 = "6" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.13 all review 'Disable X11 Forwarding for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cp /etc/ssh/sshd_config /etc/ssh/sshd_config.orig
awk '/^X11Forwarding / { $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.14 all ready 'Disable "nobody" Access for RPC Encryption Key Storage Service (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
cp keyserv keyserv.orig
awk '/ENABLE_NOBODY_KEYS=/ { $1 = "ENABLE_NOBODY_KEYS=NO" } { print }' keyserv > keyserv.CIS
mv keyserv.CIS keyserv
:
CIS_COMMANDS

setting 6.15 all review 'Secure the GRUB Menu (Intel) (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/lib/grub2/bios/bin/grub-mkpasswd-pbkdf2
Enter password:
Reenter password:
PBKDF2 hash of your password is <em><password_hash></em>

#!/bin/sh
/usr/bin/cat > /rpool/boot/grub/password.cfg<<EOF
#
# GRUB password
#
set superusers="root"
password_pbkdf2 root <em><password_hash></em>
EOF
/usr/bin/chmod 600 /rpool/boot/grub/password.cfg
/usr/bin/echo 'source /@/boot/grub/password.cfg'

/usr/bin/chmod 700 /usr/lib/grub2/bios/etc/grub.d/01_password
/usr/sbin/bootadm set-menu timeout=30
:
CIS_COMMANDS

setting 6.16 all ready 'Restrict root Login to System Console (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/CONSOLE=/ { print "CONSOLE=/dev/console"; next }; { print }' login > login.CIS
mv login.CIS login
:
CIS_COMMANDS

setting 6.17 all review 'Set Retry Limit for Account Lockout (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/RETRIES=/ { $1 = "RETRIES=3" } { print }' login >login.CIS
mv login.CIS login
cd /etc/security
awk '/LOCK_AFTER_RETRIES=/ { $1 = "LOCK_AFTER_RETRIES=YES" } { print }' policy.conf > policy.conf.CIS
mv policy.conf.CIS policy.conf
svcadm restart svc:/system/name-service/cache

usermod -K lock_after_retries=no oracle
:
CIS_COMMANDS

setting 7.1 all review 'Set Password Expiration Parameters on Active Accounts (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
logins -ox | awk -F: '($1 == "root" || $8 == "LK" || $8 == "NL") { next } ; { cmd = "passwd" } ; ($11 < 91) { cmd = cmd " -x 91" } ($10 < 7) { cmd = cmd " -n 7" } ($12 < 28) { cmd = cmd " -w 28" } (cmd != "passwd") { print cmd " " $1 }' > /etc/CISupd_accounts
/sbin/sh /etc/CISupd_accounts
rm -f /etc/CISupd_accounts
cd /etc/default
cp passwd passwd.orig
grep -v WEEKS passwd > passwd.CIS || true
cat <<EODefaults >> passwd.CIS
MAXWEEKS=13
MINWEEKS=1
WARNWEEKS=1
EODefaults
mv passwd.CIS passwd
:
CIS_COMMANDS

setting 7.2 all review 'Set Strong Password Creation Policies (Automated)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/PASSLENGTH=/ { $1 = "PASSLENGTH=14" };
/NAMECHECK=/ { $1 = "NAMECHECK=YES" };
/HISTORY=/ { $1 = "HISTORY=10" };
/MINDIFF=/ { $1 = "MINDIFF=3" };
/MINUPPER=/ { $1 = "MINUPPER=1" };
/MINLOWER=/ { $1 = "MINLOWER=1" };
/MINSPECIAL=/ { $1 = "MINSPECIAL=1" };
/MINDIGIT=/ { $1 = "MINDIGIT=1" };
/MAXREPEATS=/ { $1 = "MAXREPEATS=1" };
/WHITESPACE=/ { $1 = "WHITESPACE=YES" };
/DICTIONDBDIR=/ { $1 = "DICTIONDBDIR=/var/passwd" };
/DICTIONLIST=/ { $1 = "DICTIONLIST=/usr/share/lib/dict/words" };
{ print }' passwd > passwd.CIS
mv passwd.CIS passwd
:
CIS_COMMANDS

setting 7.3 all ready 'Set Default umask for users (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/#UMASK=/ { $1 = "UMASK=027" } { print }' login > login.CIS
mv login.CIS login
:
CIS_COMMANDS

setting 7.4 all review 'Set Default File Creation Mask for FTP Users (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cd /etc
if [ "`grep '^Umask' proftpd.conf`" ]; then
     awk '/^Umask/ { $2 = "027" } { print }' proftpd.conf > proftpd.conf.CIS
     mv proftpd.conf.CIS proftpd.conf
  else
     echo "Umask 027" >> proftpd.conf
  fi
:
CIS_COMMANDS

setting 7.5 all review 'Set "mesg n" as Default for All Users (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cd /etc
for file in profile .login ; do
     if [ "`grep mesg $file`" ]; then
        awk '$1 == "mesg" { $2 = "n" } { print }' $file > $file.CIS
        mv $file.CIS $file
     else
        echo mesg n >> $file
     fi
   done
:
CIS_COMMANDS

setting 7.6 all review 'Lock Inactive User Accounts (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 35

usermod -f 35 [name]

rolemod -f 35 [name]
:
CIS_COMMANDS

setting 8.1 all ready 'Create Warnings for Standard Login Services (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/motd
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
chown root:root /etc/issue
chmod 644 /etc/issue
:
CIS_COMMANDS

setting 8.2 all ready 'Enable a Warning Banner for the FTP service (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/proftpd.conf "DisplayConnect /etc/issue"
svcadm restart ftp
:
CIS_COMMANDS

setting 8.3 all review 'Enable a Warning Banner for the SSH Service (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^#Banner/ { $1 = "Banner" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 8.5 all ready 'Check that the Banner Setting for telnet is Null (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/^BANNER=/ { $1 = "BANNER=" }; { print }' telnetd > telnetd.CIS
mv telnetd.CIS telnetd
:
CIS_COMMANDS

setting 9.1 all ready 'Check for Remote Consoles (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/consadm [-d device...]
:
CIS_COMMANDS

setting 9.4 all review 'Verify System Account Default Passwords (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -d [username]
passwd -l <em>[username]

passwd -d [username]
passwd -N <em>[username]
:
CIS_COMMANDS

setting 9.5 all review 'Verify System File Permissions (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg fix
:
CIS_COMMANDS

setting 9.22 all review 'Find SUID/SGID System Executables (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
elfsign verify -e /usr/bin/su
elfsign: verification of /usr/bin/su passed.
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
