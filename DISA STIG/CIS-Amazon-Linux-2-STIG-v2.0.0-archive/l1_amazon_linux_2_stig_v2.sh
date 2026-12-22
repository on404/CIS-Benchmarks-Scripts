#!/usr/bin/env bash
# CIS Amazon Linux 2 STIG Benchmark v2.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_amazon_linux_2_stig_v2.sh                             list the settings, change nothing
#   ./l1_amazon_linux_2_stig_v2.sh --show                      list them with their commands and checks
#   ./l1_amazon_linux_2_stig_v2.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_amazon_linux_2_stig_v2.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_amazon_linux_2_stig_v2.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_amazon_linux_2_stig_v2.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_amazon_linux_2_stig_v2.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='amzn'; WANT_VERSION='2'
NAME='l1_amazon_linux_2_stig_v2'; PRODUCT='Amazon Linux 2 STIG'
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

TOTAL=151; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 all review 'Ensure mounting of cramfs filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod cramfs
:
CIS_COMMANDS

setting 1.1.1.3 all review 'Ensure mounting of udf filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod udf
:
CIS_COMMANDS

setting 1.1.2 all review 'Ensure /tmp is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec,nodev,nosuid /tmp

[ ! -f /etc/systemd/system/tmp.mount ] && cp -v /usr/lib/systemd/system/tmp.mount /etc/systemd/system/

systemctl daemon-reload

systemctl --now unmask tmp.mount
:
CIS_COMMANDS

setting 1.1.3 all review 'Ensure noexec option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /tmp

systemctl daemon-reload

systemctl restart tmp.mount
:
CIS_COMMANDS

setting 1.1.4 all review 'Ensure nodev option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /tmp

systemctl daemon-reload

systemctl restart tmp.mount
:
CIS_COMMANDS

setting 1.1.5 all review 'Ensure nosuid option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /tmp

systemctl daemon-reload

systemctl restart tmp.mount
:
CIS_COMMANDS

setting 1.1.6 all review 'Ensure /dev/shm is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec,nodev,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.7 all review 'Ensure noexec option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec,nodev,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.8 all review 'Ensure nodev option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec,nodev,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.9 all review 'Ensure nosuid option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec,nodev,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.12 all review 'Ensure /var/tmp partition includes the noexec option (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /var/tmp
:
CIS_COMMANDS

setting 1.1.13 all review 'Ensure /var/tmp partition includes the nodev option (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /var/tmp
:
CIS_COMMANDS

setting 1.1.14 all review 'Ensure /var/tmp partition includes the nosuid option (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /var/tmp
:
CIS_COMMANDS

setting 1.1.18 all review 'Ensure /home partition includes the nodev option (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /home
:
CIS_COMMANDS

setting 1.1.25 all ready 'Ensure sticky bit is set on all world-writable directories (Automated)' '' <<'CIS_COMMANDS'
set -e
df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked autofs
cis_svc stopped autofs
cis_pkg absent autofs
CIS_CHECK
setting 1.1.27 server review 'Disable Automounting (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl --now mask autofs

yum remove -y autofs
:
CIS_COMMANDS

setting 1.3.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y aide

aide --init
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
:
CIS_COMMANDS

setting 1.3.2 all review 'Ensure filesystem integrity is regularly checked (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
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
[ ! -e /boot/grub2/grub.cfg ] || cis_owner root root /boot/grub2/grub.cfg
[ ! -e /boot/grub2/grub.cfg ] || cis_mode og-rwx /boot/grub2/grub.cfg
[ ! -e /boot/grub2/user.cfg ] || cis_owner root root /boot/grub2/user.cfg
[ ! -e /boot/grub2/user.cfg ] || cis_mode og-rwx /boot/grub2/user.cfg
CIS_CHECK
setting 1.4.2 all review 'Ensure permissions on bootloader config are configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
[ -f /boot/grub2/grub.cfg ] && chown root:root /boot/grub2/grub.cfg
[ -f /boot/grub2/grub.cfg ] && chmod og-rwx /boot/grub2/grub.cfg
[ -f /boot/grub2/user.cfg ] && chown root:root /boot/grub2/user.cfg
[ -f /boot/grub2/user.cfg ] && chmod og-rwx /boot/grub2/user.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl fs.suid_dumpable 0
CIS_CHECK
setting 1.5.1 all review 'Ensure core dumps are restricted (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl -w fs.suid_dumpable=0

systemctl daemon-reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.randomize_va_space 2
CIS_CHECK
setting 1.5.3 all review 'Ensure address space layout randomization (ASLR) is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.5.4 all review 'Ensure prelink is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
prelink -ua

yum remove -y prelink
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libselinux
CIS_CHECK
setting 1.6.1.1 all ready 'Ensure SELinux is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y libselinux
:
CIS_COMMANDS

setting 1.6.1.2 all review 'Ensure SELinux is not disabled in bootloader configuration (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
CIS_COMMANDS

setting 1.6.1.4 all review 'Ensure the SELinux mode is enforcing or permissive (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
setenforce 1

setenforce 0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent setroubleshoot
CIS_CHECK
setting 1.6.1.7 server review 'Ensure SETroubleshoot is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y setroubleshoot
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent mcstrans
CIS_CHECK
setting 1.6.1.8 all review 'Ensure the MCS Translation Service (mcstrans) is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y mcstrans
:
CIS_COMMANDS

setting 1.7.1 all review 'Ensure message of the day is configured properly (Automated)' 'it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
rm /etc/motd
:
CIS_COMMANDS

setting 1.7.2 all ready 'Ensure local login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.7.4 all ready 'Ensure remote login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/motd
cis_mode u-x,go-wx /etc/motd
CIS_CHECK
setting 1.7.5 all ready 'Ensure permissions on /etc/motd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/motd
chmod u-x,go-wx /etc/motd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/issue
cis_mode u-x,go-wx /etc/issue
CIS_CHECK
setting 1.7.6 all ready 'Ensure permissions on /etc/issue are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/issue
chmod u-x,go-wx /etc/issue
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/issue.net
cis_mode u-x,go-wx /etc/issue.net
CIS_CHECK
setting 1.7.7 all ready 'Ensure permissions on /etc/issue.net are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/issue.net
chmod u-x,go-wx /etc/issue.net
:
CIS_COMMANDS

setting 1.9 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
yum update
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent xinetd
CIS_CHECK
setting 2.1.1 all review 'Ensure xinetd is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y xinetd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present chrony
cis_pkg present ntp
CIS_CHECK
setting 2.2.1.1 all review 'Ensure time synchronization is in use (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
yum install -y chrony

yum install -y ntp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled ntpd
cis_svc running ntpd
CIS_CHECK
setting 2.2.1.3 all review 'Ensure ntp is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload

systemctl --now enable ntpd
:
CIS_COMMANDS

setting 2.2.2 server review 'Ensure X11 Server components are not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y xorg-x11-server*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped avahi-daemon.socket avahi-daemon.service
cis_pkg absent avahi-autoipd avahi
CIS_CHECK
setting 2.2.3 server review 'Ensure Avahi Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daemon.socket avahi-daemon.service
yum remove -y avahi-autoipd avahi
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent cups
CIS_CHECK
setting 2.2.4 server review 'Ensure CUPS is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y cups
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent dhcp
CIS_CHECK
setting 2.2.5 all review 'Ensure DHCP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y dhcp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent openldap-servers
CIS_CHECK
setting 2.2.6 all review 'Ensure LDAP server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y openldap-servers
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent bind
CIS_CHECK
setting 2.2.7 all review 'Ensure DNS Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y bind
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent vsftpd
CIS_CHECK
setting 2.2.8 all review 'Ensure FTP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y vsftpd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent httpd
CIS_CHECK
setting 2.2.9 all review 'Ensure HTTP server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y httpd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent dovecot
CIS_CHECK
setting 2.2.10 all review 'Ensure IMAP and POP3 server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y dovecot
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent samba
CIS_CHECK
setting 2.2.11 all review 'Ensure Samba is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y samba
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent squid
CIS_CHECK
setting 2.2.12 all review 'Ensure HTTP Proxy Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y squid
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent net-snmp
CIS_CHECK
setting 2.2.13 all review 'Ensure net-snmp is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y net-snmp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ypserv
CIS_CHECK
setting 2.2.14 all review 'Ensure NIS server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y ypserv
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent telnet-server
CIS_CHECK
setting 2.2.15 all review 'Ensure telnet-server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y telnet-server
:
CIS_COMMANDS

setting 2.2.16 all review 'Ensure mail transfer agent is configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nfs-utils
cis_svc masked nfs-server
cis_svc stopped nfs-server
CIS_CHECK
setting 2.2.17 all review 'Ensure nfs-utils is not installed or the nfs-server service is masked (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y nfs-utils

systemctl --now mask nfs-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rpcbind
cis_svc masked rpcbind
cis_svc stopped rpcbind
cis_svc masked rpcbind.socket
cis_svc stopped rpcbind.socket
CIS_CHECK
setting 2.2.18 all review 'Ensure rpcbind is not installed or the rpcbind services are masked (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y rpcbind

systemctl --now mask rpcbind
systemctl --now mask rpcbind.socket
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsync
cis_svc masked rsyncd
cis_svc stopped rsyncd
CIS_CHECK
setting 2.2.19 all review 'Ensure rsync is not installed or the rsyncd service is masked (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y rsync

systemctl --now mask rsyncd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ypbind
CIS_CHECK
setting 2.3.1 all review 'Ensure NIS Client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y ypbind
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsh
CIS_CHECK
setting 2.3.2 all review 'Ensure rsh client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y rsh
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent talk
CIS_CHECK
setting 2.3.3 all review 'Ensure talk client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y talk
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
cis_pkg absent openldap-clients
CIS_CHECK
setting 2.3.5 all review 'Ensure LDAP client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y openldap-clients
:
CIS_COMMANDS

setting 2.4 all review 'Ensure nonessential services are removed or masked (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y <package_name>

systemctl --now mask <service_name>
:
CIS_COMMANDS

setting 3.1.2 server review 'Ensure wireless interfaces are disabled (Automated)' 'a long script had wrapped lines; it turns off Wi-Fi' <<'CIS_COMMANDS'
#!/bin/bash
if command -v nmcli >/dev/null 2>&1 ; then
   nmcli radio all off
else
   if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
      mname=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver/module)";done | sort -u)
      for dm in $mname; do
         cis_add_lines /etc/modprobe.d/disable_wireless.conf "install $dm /bin/true"
      done
   fi
fi
CIS_COMMANDS

setting 3.2.1 all review 'Ensure IP forwarding is disabled (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1 || true
grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1 || true
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.send_redirects 0
cis_sysctl net.ipv4.conf.default.send_redirects 0
CIS_CHECK
setting 3.2.2 all review 'Ensure packet redirect sending is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.send_redirects=0
sysctl -w net.ipv4.conf.default.send_redirects=0
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.accept_source_route 0
cis_sysctl net.ipv4.conf.default.accept_source_route 0
cis_sysctl net.ipv6.conf.all.accept_source_route 0
cis_sysctl net.ipv6.conf.default.accept_source_route 0
CIS_CHECK
setting 3.3.1 all review 'Ensure source routed packets are not accepted (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.accept_source_route=0
sysctl -w net.ipv4.conf.default.accept_source_route=0
sysctl -w net.ipv4.route.flush=1

sysctl -w net.ipv6.conf.all.accept_source_route=0
sysctl -w net.ipv6.conf.default.accept_source_route=0
sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.accept_redirects 0
cis_sysctl net.ipv4.conf.default.accept_redirects 0
cis_sysctl net.ipv6.conf.all.accept_redirects 0
cis_sysctl net.ipv6.conf.default.accept_redirects 0
CIS_CHECK
setting 3.3.2 all review 'Ensure ICMP redirects are not accepted (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.accept_redirects=0
sysctl -w net.ipv4.conf.default.accept_redirects=0
sysctl -w net.ipv4.route.flush=1

sysctl -w net.ipv6.conf.all.accept_redirects=0
sysctl -w net.ipv6.conf.default.accept_redirects=0
sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.secure_redirects 0
cis_sysctl net.ipv4.conf.default.secure_redirects 0
CIS_CHECK
setting 3.3.4 all review 'Ensure secure ICMP redirects are not accepted (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.secure_redirects=0
sysctl -w net.ipv4.conf.default.secure_redirects=0
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.log_martians 1
cis_sysctl net.ipv4.conf.default.log_martians 1
CIS_CHECK
setting 3.3.5 all review 'Ensure suspicious packets are logged (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.log_martians=1
sysctl -w net.ipv4.conf.default.log_martians=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.icmp_echo_ignore_broadcasts 1
CIS_CHECK
setting 3.3.6 all review 'Ensure broadcast ICMP requests are ignored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.icmp_ignore_bogus_error_responses 1
CIS_CHECK
setting 3.3.7 all review 'Ensure bogus ICMP responses are ignored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.rp_filter 1
cis_sysctl net.ipv4.conf.default.rp_filter 1
CIS_CHECK
setting 3.3.8 all review 'Ensure Reverse Path Filtering is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.rp_filter=1
sysctl -w net.ipv4.conf.default.rp_filter=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.tcp_syncookies 1
CIS_CHECK
setting 3.3.9 all review 'Ensure TCP SYN Cookies is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.tcp_syncookies=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.all.accept_ra 0
cis_sysctl net.ipv6.conf.default.accept_ra 0
CIS_CHECK
setting 3.3.10 all review 'Ensure IPv6 router advertisements are not accepted (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv6.conf.all.accept_ra=0
sysctl -w net.ipv6.conf.default.accept_ra=0
sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld iptables
CIS_CHECK
setting 3.5.1.1 all ready 'Ensure firewalld is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y firewalld iptables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped iptables
cis_svc stopped ip6tables
cis_pkg absent iptables-services
CIS_CHECK
setting 3.5.1.2 all review 'Ensure iptables-services not installed with firewalld (Automated)' 'it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl stop iptables
systemctl stop ip6tables
yum remove -y iptables-services
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nftables
cis_svc masked nftables
cis_svc stopped nftables
CIS_CHECK
setting 3.5.1.3 all review 'Ensure nftables either not installed or masked with firewalld (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum remove -y nftables

systemctl --now mask nftables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked firewalld
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 3.5.1.4 all review 'Ensure firewalld service enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask firewalld

systemctl --now enable firewalld
:
CIS_COMMANDS

setting 3.5.1.5 all review 'Ensure firewalld default zone is set (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --set-default-zone=<NAME_OF_ZONE>

firewall-cmd --set-default-zone=public
:
CIS_COMMANDS

setting 3.5.1.6 all review 'Ensure network interfaces are assigned to appropriate zone (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --zone=<Zone NAME> --change-interface=<INTERFACE NAME>

firewall-cmd --zone=customezone --change-interface=eth0
:
CIS_COMMANDS

setting 3.5.1.7 all review 'Ensure firewalld drops unnecessary services and ports (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --remove-service=<service>

firewall-cmd --remove-service=cockpit

firewall-cmd --remove-port=<port-number>/<port-type>

firewall-cmd --remove-port=25/tcp

firewall-cmd --runtime-to-permanent
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nftables
CIS_CHECK
setting 3.5.2.1 all ready 'Ensure nftables is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y nftables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent firewalld
cis_svc masked firewalld
cis_svc stopped firewalld
CIS_CHECK
setting 3.5.2.2 all review 'Ensure firewalld is either not installed or masked with nftables (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum remove -y firewalld

systemctl --now mask firewalld
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped iptables
cis_svc stopped ip6tables
cis_pkg absent iptables-services
CIS_CHECK
setting 3.5.2.3 all review 'Ensure iptables-services not installed with nftables (Automated)' 'it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl stop iptables
systemctl stop ip6tables
yum remove -y iptables-services
:
CIS_COMMANDS

setting 3.5.2.4 all review 'Ensure iptables are flushed with nftables (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -F

ip6tables -F
:
CIS_COMMANDS

setting 3.5.2.5 all review 'Ensure an nftables table exists (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create table inet <table name>

nft create table inet filter
:
CIS_COMMANDS

setting 3.5.2.6 all review 'Ensure nftables base chains exist (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }

nft create chain inet filter input { type filter hook input priority 0 \; }
nft create chain inet filter forward { type filter hook forward priority 0 \; }
nft create chain inet filter output { type filter hook output priority 0 \;
}
:
CIS_COMMANDS

setting 3.5.2.7 all review 'Ensure nftables loopback traffic is configured (Automated)' 'it has alternatives or conditions; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input iif lo accept
nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop

nft add rule inet filter input ip6 saddr ::1 counter drop
:
CIS_COMMANDS

setting 3.5.2.8 all review 'Ensure nftables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input ip protocol tcp ct state established accept
nft add rule inet filter input ip protocol udp ct state established accept
nft add rule inet filter input ip protocol icmp ct state established accept
nft add rule inet filter output ip protocol tcp ct state new,related,established accept
nft add rule inet filter output ip protocol udp ct state new,related,established accept
nft add rule inet filter output ip protocol icmp ct state new,related,established accept
:
CIS_COMMANDS

setting 3.5.2.9 all review 'Ensure nftables default deny firewall policy (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft chain <table family> <table name> <chain name> { policy drop \; }

nft chain inet filter input { policy drop \; }
nft chain inet filter forward { policy drop \; }
nft chain inet filter output { policy drop \; }
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled nftables
CIS_CHECK
setting 3.5.2.10 all review 'Ensure nftables service is enabled (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl enable nftables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present iptables iptables-services
CIS_CHECK
setting 3.5.3.1.1 all review 'Ensure iptables packages are installed (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum install -y iptables iptables-services
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nftables
CIS_CHECK
setting 3.5.3.1.2 all review 'Ensure nftables is not installed with iptables (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove -y nftables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent firewalld
cis_svc masked firewalld
cis_svc stopped firewalld
CIS_CHECK
setting 3.5.3.1.3 all review 'Ensure firewalld is either not installed or masked with iptables (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum remove -y firewalld

systemctl --now mask firewalld
:
CIS_COMMANDS

setting 3.5.3.2.1 all review 'Ensure iptables loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j DROP
:
CIS_COMMANDS

setting 3.5.3.2.2 all review 'Ensure iptables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.2.3 all review 'Ensure iptables rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.2.4 all review 'Ensure iptables default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.5.3.2.5 all review 'Ensure iptables rules are saved (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -L

service iptables save
iptables: Saving firewall rules to /etc/sysconfig/iptables:[  OK  ]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled iptables
cis_svc running iptables
CIS_CHECK
setting 3.5.3.2.6 all review 'Ensure iptables is enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now enable iptables
:
CIS_COMMANDS

setting 3.5.3.3.1 all review 'Ensure ip6tables loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -i lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT
ip6tables -A INPUT -s ::1 -j DROP
:
CIS_COMMANDS

setting 3.5.3.3.2 all review 'Ensure ip6tables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.3.3 all review 'Ensure ip6tables firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.3.4 all review 'Ensure ip6tables default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.5.3.3.5 all review 'Ensure ip6tables rules are saved (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -L

service ip6tables save
ip6tables: Saving firewall rules to /etc/sysconfig/ip6table[  OK  ]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc running ip6tables
CIS_CHECK
setting 3.5.3.3.6 all review 'Ensure ip6tables is enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now start ip6tables
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
CIS_CHECK
setting 4.2.1.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 4.2.1.2 all ready 'Ensure rsyslog Service is enabled and running (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable rsyslog
:
CIS_COMMANDS

setting 4.2.1.4 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.1.5 all review 'Ensure rsyslog is configured to send logs to a remote log host (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.1.6 all review 'Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
$ModLoad imtcp
$InputTCPServerRun 514

systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.4 all review 'Ensure permissions on all logfiles are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /var/log -type f -exec chmod g-wx,o-rwx "{}" +
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled crond
cis_svc running crond
cis_pkg absent cronie
CIS_CHECK
setting 5.1.1 all review 'Ensure cron daemon is enabled and running (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl --now enable crond

yum remove -y cronie
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/crontab
cis_mode u-x,og-rwx /etc/crontab
cis_pkg absent cronie
CIS_CHECK
setting 5.1.2 all review 'Ensure permissions on /etc/crontab are configured (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod u-x,og-rwx /etc/crontab

yum remove -y cronie
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.hourly/
cis_mode og-rwx /etc/cron.hourly/
cis_pkg absent cronie
CIS_CHECK
setting 5.1.3 all review 'Ensure permissions on /etc/cron.hourly are configured (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/

yum remove -y cronie
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.daily
cis_mode og-rwx /etc/cron.daily
cis_pkg absent cronie
CIS_CHECK
setting 5.1.4 all review 'Ensure permissions on /etc/cron.daily are configured (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily
chmod og-rwx /etc/cron.daily

yum remove -y cronie
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.weekly/
cis_mode og-rwx /etc/cron.weekly/
cis_pkg absent cronie
CIS_CHECK
setting 5.1.5 all review 'Ensure permissions on /etc/cron.weekly are configured (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/

yum remove -y cronie
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.monthly
cis_mode og-rwx /etc/cron.monthly
cis_pkg absent cronie
CIS_CHECK
setting 5.1.6 all review 'Ensure permissions on /etc/cron.monthly are configured (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly
chmod og-rwx /etc/cron.monthly

yum remove -y cronie
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.d
cis_mode og-rwx /etc/cron.d
cis_pkg absent cronie
CIS_CHECK
setting 5.1.7 all review 'Ensure permissions on /etc/cron.d are configured (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d
chmod og-rwx /etc/cron.d

yum remove -y cronie
:
CIS_COMMANDS

setting 5.1.8 all review 'Ensure cron is restricted to authorized users (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
rm /etc/cron.deny

touch /etc/cron.allow

chown root:root /etc/cron.allow
chmod u-x,og-rwx /etc/cron.allow

yum remove -y cronie
:
CIS_COMMANDS

setting 5.1.9 all review 'Ensure at is restricted to authorized users (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
rm /etc/at.deny

touch /etc/at.allow

chown root:root /etc/at.allow
chmod u-x,og-rwx /etc/at.allow

yum remove -y at
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 5.2.1 all ready 'Ensure sudo is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y sudo
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/ssh/sshd_config
cis_mode og-rwx /etc/ssh/sshd_config
CIS_CHECK
setting 5.3.3 all ready 'Ensure permissions on /etc/ssh/sshd_config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config
chmod og-rwx /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 5.3.4 all review 'Ensure permissions on SSH private host key files are configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod u-x,g-wx,o-rwx {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:ssh_keys
        OR
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
:
CIS_COMMANDS

setting 5.3.5 all ready 'Ensure permissions on SSH public host key files are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod u-x,go-wx {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
:
CIS_COMMANDS

setting 5.4.3 all review 'Ensure password hashing algorithm is SHA-512 (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk -F: '( $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $1 !~ /^(nfs)?nobody$/ && $1 != "root" ) { print $1 }' /etc/passwd | xargs -n 1 chage -d 0
:
CIS_COMMANDS

setting 5.5.1.1 all review 'Ensure password expiration is 365 days or less (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 365 <user>
:
CIS_COMMANDS

setting 5.5.1.2 all review 'Ensure minimum days between password changes is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays 1 <user>
:
CIS_COMMANDS

setting 5.5.1.3 all review 'Ensure password expiration warning days is 7 or more (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays 7 <user>
:
CIS_COMMANDS

setting 5.5.1.4 all review 'Ensure inactive password lock is 30 days or less (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 30

chage --inactive 30 <user>
:
CIS_COMMANDS

setting 5.5.2 all review 'Ensure system accounts are secured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(which nologin) <user>

usermod -L <user>
:
CIS_COMMANDS

setting 5.5.3 all review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 5.5.5 all review 'Ensure default user umask is configured (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
vi /etc/profile.d/set_umask.sh
umask 027

grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b|[0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bashrc* || true
:
CIS_COMMANDS

setting 5.7 all review 'Ensure access to the su command is restricted (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/passwd
cis_mode u-x,g-wx,o-wx /etc/passwd
CIS_CHECK
setting 6.1.2 all ready 'Ensure permissions on /etc/passwd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd
chmod u-x,g-wx,o-wx /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/passwd-
cis_mode u-x,go-wx /etc/passwd-
CIS_CHECK
setting 6.1.3 all ready 'Ensure permissions on /etc/passwd- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd-
chmod u-x,go-wx /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/shadow
cis_mode 0000 /etc/shadow
CIS_CHECK
setting 6.1.4 all ready 'Ensure permissions on /etc/shadow are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow
chmod 0000 /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/shadow-
cis_mode 0000 /etc/shadow-
CIS_CHECK
setting 6.1.5 all ready 'Ensure permissions on /etc/shadow- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow-
chmod 0000 /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/gshadow-
cis_mode 0000 /etc/gshadow-
CIS_CHECK
setting 6.1.6 all ready 'Ensure permissions on /etc/gshadow- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow-
chmod 0000 /etc/gshadow-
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
cis_owner root root /etc/group
cis_mode u-x,g-wx,o-wx /etc/group
CIS_CHECK
setting 6.1.8 all ready 'Ensure permissions on /etc/group are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group
chmod u-x,g-wx,o-wx /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/group-
cis_mode u-x,go-wx /etc/group-
CIS_CHECK
setting 6.1.9 all ready 'Ensure permissions on /etc/group- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group-
chmod u-x,go-wx /etc/group-
:
CIS_COMMANDS

setting 6.2.1 all review 'Ensure accounts in /etc/passwd use shadowed passwords (Automated)' 'it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -e 's/^\([a-zA-Z0-9_]*\):[^:]*:/\1:x:/' -i /etc/passwd
:
CIS_COMMANDS

setting 6.2.2 all review 'Ensure /etc/shadow password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
:
CIS_COMMANDS

setting 6.2.4 all review 'Ensure shadow group is empty (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/(^shadow:[^:]*:[^:]*:)([^:]+$)/\1/' /etc/group

usermod -g <primary group> <user>
:
CIS_COMMANDS

setting 6.2.11 all review 'Ensure all users'\'' home directories exist (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
   if [ ! -d "$dir" ]; then
      mkdir "$dir"
      chmod g-w,o-wrx "$dir"
      chown "$user" "$dir"
   fi
done
CIS_COMMANDS

setting 6.2.12 all review 'Ensure users own their home directories (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
   if [ ! -d "$dir" ]; then
      echo "User: \"$user\" home directory: \"$dir\" does not exist, creating home directory"
      mkdir "$dir"
      chmod g-w,o-rwx "$dir"
      chown "$user" "$dir"
   else
      owner=$(stat -L -c "%U" "$dir")
      if [ "$owner" != "$user" ]; then
         chmod g-w,o-rwx "$dir"
         chown "$user" "$dir"
      fi
   fi
done
CIS_COMMANDS

setting 6.2.13 all review 'Ensure users'\'' home directories permissions are 750 or more restrictive (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) {print $6}' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      dirperm=$(stat -L -c "%A" "$dir")
      if [ "$(echo "$dirperm" | cut -c6)" != "-" ] || [ "$(echo "$dirperm" | cut -c8)" != "-" ] || [ "$(echo "$dirperm" | cut -c9)" != "-" ] || [ "$(echo "$dirperm" | cut -c10)" != "-" ]; then
         chmod g-w,o-rwx "$dir"
      fi
   fi
done
CIS_COMMANDS

setting 6.2.14 all review 'Ensure users'\'' dot files are not group or world writable (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      for file in "$dir"/.*; do
         if [ ! -h "$file" ] && [ -f "$file" ]; then
            fileperm=$(stat -L -c "%A" "$file")
            if [ "$(echo "$fileperm" | cut -c6)" != "-" ] || [ "$(echo "$fileperm" | cut -c9)" != "-" ]; then
               chmod go-w "$file"
            fi
         fi
      done
   fi
done
CIS_COMMANDS

setting 6.2.15 all review 'Ensure no users have .forward files (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(root|halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      file="$dir/.forward"
      [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
   fi
done
CIS_COMMANDS

setting 6.2.16 all review 'Ensure no users have .netrc files (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }'  /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      file="$dir/.netrc"
      [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
   fi
done
CIS_COMMANDS

setting 6.2.17 all review 'Ensure no users have .rhosts files (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
awk -F: '($1!~/(root|halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      file="$dir/.rhosts"
      [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
   fi
done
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
