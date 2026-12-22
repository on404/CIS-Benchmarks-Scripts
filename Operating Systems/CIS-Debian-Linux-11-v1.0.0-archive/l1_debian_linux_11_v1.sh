#!/usr/bin/env bash
# CIS Debian Linux 11 Benchmark v1.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_debian_linux_11_v1.sh                             list the settings, change nothing
#   ./l1_debian_linux_11_v1.sh --show                      list them with their commands and checks
#   ./l1_debian_linux_11_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_debian_linux_11_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_debian_linux_11_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_debian_linux_11_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_debian_linux_11_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='debian'; WANT_VERSION='11'
NAME='l1_debian_linux_11_v1'; PRODUCT='Debian Linux 11'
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

TOTAL=182; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 all review 'Ensure mounting of cramfs filesystems is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="cramfs" # set module name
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

check_for <<'CIS_CHECK'
cis_svc unmasked tmp.mount
CIS_CHECK
setting 1.1.2.1 all review 'Ensure /tmp is a separate partition (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl unmask tmp.mount
:
CIS_COMMANDS

setting 1.1.2.2 all review 'Ensure nodev option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.3 all review 'Ensure noexec option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.4 all review 'Ensure nosuid option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.3.2 all review 'Ensure nodev option set on /var partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var
:
CIS_COMMANDS

setting 1.1.3.3 all review 'Ensure nosuid option set on /var partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var
:
CIS_COMMANDS

setting 1.1.4.2 all review 'Ensure noexec option set on /var/tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.4.3 all review 'Ensure nosuid option set on /var/tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.4.4 all review 'Ensure nodev option set on /var/tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.5.2 all review 'Ensure nodev option set on /var/log partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.5.3 all review 'Ensure noexec option set on /var/log partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.5.4 all review 'Ensure nosuid option set on /var/log partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.6.2 all review 'Ensure noexec option set on /var/log/audit partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.6.3 all review 'Ensure nodev option set on /var/log/audit partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.6.4 all review 'Ensure nosuid option set on /var/log/audit partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.7.2 all review 'Ensure nodev option set on /home partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /home
:
CIS_COMMANDS

setting 1.1.7.3 all review 'Ensure nosuid option set on /home partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /home
:
CIS_COMMANDS

setting 1.1.8.1 all review 'Ensure nodev option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.8.2 all review 'Ensure noexec option set on /dev/shm partition (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.8.3 all review 'Ensure nosuid option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent autofs
cis_svc stopped autofs
cis_svc masked autofs
CIS_CHECK
setting 1.1.9 server review 'Disable Automounting (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y autofs

systemctl stop autofs
systemctl mask autofs
:
CIS_COMMANDS

setting 1.1.10 server review 'Disable USB Storage (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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

setting 1.3.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y aide aide-common

aideinit
mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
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

setting 1.4.1 all review 'Ensure bootloader password is set (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
PBKDF2 hash of your password is <encrypted-password>

update-grub
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /boot/grub/grub.cfg
cis_mode u-wx,go-rwx /boot/grub/grub.cfg
CIS_CHECK
setting 1.4.2 all ready 'Ensure permissions on bootloader config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /boot/grub/grub.cfg
chmod u-wx,go-rwx /boot/grub/grub.cfg
:
CIS_COMMANDS

setting 1.4.3 all review 'Ensure authentication required for single user mode (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd root
:
CIS_COMMANDS

setting 1.5.1 all review 'Ensure address space layout randomization (ASLR) is enabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf "
kernel.randomize_va_space = 2
" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.5.2 all review 'Ensure prelink is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
prelink -ua

apt purge -y prelink
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped apport.service
cis_svc disabled apport.service
cis_svc stopped apport.service
cis_pkg absent apport
CIS_CHECK
setting 1.5.3 all review 'Ensure Automatic Error Reporting is not enabled (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop apport.service
systemctl --now disable apport.service

apt purge -y apport
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl fs.suid_dumpable 0
CIS_CHECK
setting 1.5.4 all review 'Ensure core dumps are restricted (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl -w fs.suid_dumpable=0

systemctl daemon-reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present apparmor apparmor-utils
CIS_CHECK
setting 1.6.1.1 all ready 'Ensure AppArmor is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y apparmor apparmor-utils
:
CIS_COMMANDS

setting 1.6.1.2 all review 'Ensure AppArmor is enabled in the bootloader configuration (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
:
CIS_COMMANDS

setting 1.6.1.3 all review 'Ensure all AppArmor Profiles are in enforce or complain mode (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
aa-enforce /etc/apparmor.d/*

aa-complain /etc/apparmor.d/*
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

setting 1.7.3 all ready 'Ensure remote login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.7.4 all review 'Ensure permissions on /etc/motd are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/motd)
chmod u-x,go-wx $(readlink -e /etc/motd)

rm /etc/motd
:
CIS_COMMANDS

setting 1.7.5 all ready 'Ensure permissions on /etc/issue are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue)
chmod u-x,go-wx $(readlink -e /etc/issue)
:
CIS_COMMANDS

setting 1.7.6 all ready 'Ensure permissions on /etc/issue.net are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue.net)
chmod u-x,go-wx $(readlink -e /etc/issue.net)
:
CIS_COMMANDS

setting 1.8.2 all review 'Ensure GDM login banner is configured (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n -Package: \"$l_pn\" exists on the system\n - checking configuration"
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
      if ! grep -Piq '^\h*banner-message-enable\h*=\h*true\b' /etc/dconf/db/$l_gdmprofile.d/*; then
         echo "creating gdm keyfile for machine-wide settings"
         if ! grep -Piq -- '^\h*banner-message-enable\h*=\h*' /etc/dconf/db/$l_gdmprofile.d/*; then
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
      echo -e "\n\n - GNOME Desktop Manager isn't installed\n -Recommendation is Not Applicable\n - No remediation required\n"
   fi
}

apt purge -y gdm3
CIS_COMMANDS

setting 1.8.3 all review 'Ensure GDM disable-user-list option is enabled (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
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

apt purge -y gdm3
CIS_COMMANDS

setting 1.8.4 all review 'Ensure GDM screen locks when the user is idle (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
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

setting 1.8.5 all review 'Ensure GDM screen locks cannot be overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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
         echo -e " - \"idle-delay\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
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
         echo -e " - \"lock-delay\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
      fi
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}

dconf update
CIS_COMMANDS

setting 1.8.6 server review 'Ensure GDM automatic mounting of removable media is disabled (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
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

apt purge -y gdm3
CIS_COMMANDS

setting 1.8.7 server review 'Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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

setting 1.8.8 all review 'Ensure GDM autorun-never is enabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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

setting 1.8.9 all review 'Ensure GDM autorun-never is not overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n -Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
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
         echo -e " - \"autorun-never\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM autorun-never is enabled\" and follow this Recommendation again"
      fi
      # update dconf database
      dconf update
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
CIS_COMMANDS

setting 1.9 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt upgrade

apt dist-upgrade
:
CIS_COMMANDS

setting 2.1.1.1 all review 'Ensure a single time synchronization daemon is in use (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt install -y chrony

systemctl stop systemd-timesyncd.service
systemctl --now mask systemd-timesyncd.service

apt purge -y ntp

apt purge -y chrony

apt purge -y ntp

apt install -y ntp

systemctl stop systemd-timesyncd.service
systemctl --now mask systemd-timesyncd.service

apt purge -y chrony
:
CIS_COMMANDS

setting 2.1.2.1 all review 'Ensure chrony is configured with authorized timeserver (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl restart chronyd
- OR if sources are in a .sources file -
chronyc reload sources

apt purge -y chrony
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent chrony
CIS_CHECK
setting 2.1.2.2 all review 'Ensure chrony is running as user _chrony (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y chrony
:
CIS_COMMANDS

setting 2.1.2.3 all review 'Ensure chrony is enabled and running (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl unmask chrony.service

systemctl --now enable chrony.service

apt purge -y chrony
:
CIS_COMMANDS

setting 2.1.3.1 all review 'Ensure systemd-timesyncd configured with authorized timeserver (Manual)' 'CIS marks it as Manual; a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
#!/usr/bin/env bash
ntp_ts="time.nist.gov"
ntp_fb="time-a-g.nist.gov time-b-g.nist.gov time-c-g.nist.gov" disfile="/etc/systemd/timesyncd.conf.d/50-timesyncd.conf"
if ! find /etc/systemd -type f -name '*.conf' -exec grep -Ph '^\h*NTP=\H+' {} +; then
   [ ! -d /etc/systemd/timesyncd.conf.d ] && mkdir /etc/systemd/timesyncd.conf.d
   ! grep -Pqs '^\h*\[Time\]' "$disfile" && echo "[Time]" >> "$disfile"
   echo "NTP=$ntp_ts" >> "$disfile"
fi
if ! find /etc/systemd -type f -name '*.conf' -exec grep -Ph '^\h*FallbackNTP=\H+' {} +; then
   [ ! -d /etc/systemd/timesyncd.conf.d ] && mkdir /etc/systemd/timesyncd.conf.d
   ! grep -Pqs '^\h*\[Time\]' "$disfile" && echo "[Time]" >> "$disfile"
   echo "FallbackNTP=$ntp_fb" >> "$disfile"
fi

systemctl try-reload-or-restart systemd-timesyncd

systemctl --now mask systemd-timesyncd
CIS_COMMANDS

setting 2.1.3.2 all review 'Ensure systemd-timesyncd is enabled and running (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl unmask systemd-timesyncd.service

systemctl --now enable systemd-timesyncd.service

systemctl --now mask systemd-timesyncd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ntp
CIS_CHECK
setting 2.1.4.1 all review 'Ensure ntp access control is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y ntp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ntp
CIS_CHECK
setting 2.1.4.2 all review 'Ensure ntp is configured with authorized timeserver (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl restart ntp

apt purge -y ntp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ntp
CIS_CHECK
setting 2.1.4.3 all review 'Ensure ntp is running as user ntp (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl restart ntp.service

apt purge -y ntp
:
CIS_COMMANDS

setting 2.1.4.4 all review 'Ensure ntp is enabled and running (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl unmask ntp.service

systemctl --now enable ntp.service

apt purge -y ntp
:
CIS_COMMANDS

setting 2.2.1 server review 'Ensure X Window System is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y xserver-xorg*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped avahi-daaemon.service
cis_svc stopped avahi-daemon.socket
cis_pkg absent avahi-daemon
CIS_CHECK
setting 2.2.2 all review 'Ensure Avahi Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daaemon.service
systemctl stop avahi-daemon.socket
apt purge -y avahi-daemon
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent cups
CIS_CHECK
setting 2.2.3 server review 'Ensure CUPS is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y cups
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent isc-dhcp-server
CIS_CHECK
setting 2.2.4 all review 'Ensure DHCP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y isc-dhcp-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent slapd
CIS_CHECK
setting 2.2.5 all review 'Ensure LDAP server is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y slapd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nfs-kernel-server
CIS_CHECK
setting 2.2.6 all review 'Ensure NFS is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y nfs-kernel-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent bind9
CIS_CHECK
setting 2.2.7 all review 'Ensure DNS Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y bind9
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent vsftpd
CIS_CHECK
setting 2.2.8 all review 'Ensure FTP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y vsftpd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent apache2
CIS_CHECK
setting 2.2.9 all review 'Ensure HTTP server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y apache2
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent dovecot-imapd dovecot-pop3d
CIS_CHECK
setting 2.2.10 all review 'Ensure IMAP and POP3 server are not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y dovecot-imapd dovecot-pop3d
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent samba
CIS_CHECK
setting 2.2.11 all review 'Ensure Samba is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y samba
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent squid
CIS_CHECK
setting 2.2.12 all review 'Ensure HTTP Proxy Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y squid
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent snmp
CIS_CHECK
setting 2.2.13 all review 'Ensure SNMP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y snmp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nis
CIS_CHECK
setting 2.2.14 all review 'Ensure NIS Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y nis
:
CIS_COMMANDS

setting 2.2.15 all review 'Ensure mail transfer agent is configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsync
cis_svc stopped rsync
cis_svc masked rsync
CIS_CHECK
setting 2.2.16 all review 'Ensure rsync service is either not installed or masked (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y rsync

systemctl stop rsync
systemctl mask rsync
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nis
CIS_CHECK
setting 2.3.1 all review 'Ensure NIS Client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y nis
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsh-client
CIS_CHECK
setting 2.3.2 all review 'Ensure rsh client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y rsh-client
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent talk
CIS_CHECK
setting 2.3.3 all review 'Ensure talk client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y talk
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent telnet
CIS_CHECK
setting 2.3.4 all review 'Ensure telnet client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y telnet
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ldap-utils
CIS_CHECK
setting 2.3.5 all review 'Ensure LDAP client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y ldap-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rpcbind
CIS_CHECK
setting 2.3.6 all review 'Ensure RPC is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y rpcbind
:
CIS_COMMANDS

setting 2.4 all review 'Ensure nonessential services are removed or masked (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y <package_name>

systemctl stop <service_name>.socket
systemctl stop <service_name>.service
systemctl mask <service_name>.socket
systemctl mask <service_name>.service
:
CIS_COMMANDS

setting 3.1.1 all review 'Ensure system is checked to determine if IPv6 is enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub

printf "
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
" >> /etc/sysctl.d/60-disable_ipv6.conf

{
   sysctl -w net.ipv6.conf.all.disable_ipv6=1
   sysctl -w net.ipv6.conf.default.disable_ipv6=1
   sysctl -w net.ipv6.route.flush=1
}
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

setting 3.2.1 all review 'Ensure packet redirect sending is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.conf.all.send_redirects=0 net.ipv4.conf.default.send_redirects=0"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.2.2 all review 'Ensure IP forwarding is disabled (Automated)' 'a long script had wrapped lines; it stops this computer from passing on network traffic, which Docker and virtual machines need; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.ip_forward=0 net.ipv6.conf.all.forwarding=0"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   IPV6F_CHK()
   {
      l_ipv6s=""
      grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl -- '^\h*(kernelopts=|linux|kernel)' {} \;)
      if [ -s "$grubfile" ]; then
         ! grep -P -- "^\h*(kernelopts=|linux|kernel)" "$grubfile" | grep -vq -- ipv6.disable=1 && l_ipv6s="disabled"
      fi
      if grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         sysctl net.ipv6.conf.all.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" && \
         sysctl net.ipv6.conf.default.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$"; then
         l_ipv6s="disabled"
      fi
      if [ -n "$l_ipv6s" ]; then
         echo -e "\n - IPv6 is disabled on the system, \"$l_kpname\" is not applicable"
      else
         KPF
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      if grep -q '^net.ipv6.' <<< "$l_kpe"; then
         l_kpfile="/etc/sysctl.d/60-netipv6_sysctl.conf"
         IPV6F_CHK
      else
         l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
         KPF
      fi
   done
}
CIS_COMMANDS

setting 3.3.1 all review 'Ensure source routed packets are not accepted (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.conf.all.accept_source_route=0 net.ipv4.conf.default.accept_source_route=0 net.ipv6.conf.all.accept_source_route=0 net.ipv6.conf.default.accept_source_route=0"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   IPV6F_CHK()
   {
      l_ipv6s=""
      grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl -- '^\h*(kernelopts=|linux|kernel)' {} \;)
      if [ -s "$grubfile" ]; then
         ! grep -P -- "^\h*(kernelopts=|linux|kernel)" "$grubfile" | grep -vq -- ipv6.disable=1 && l_ipv6s="disabled"
      fi
      if grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         sysctl net.ipv6.conf.all.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" && \
         sysctl net.ipv6.conf.default.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$"; then
         l_ipv6s="disabled"
      fi
      if [ -n "$l_ipv6s" ]; then
         echo -e "\n - IPv6 is disabled on the system, \"$l_kpname\" is not applicable"
      else
         KPF
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      if grep -q '^net.ipv6.' <<< "$l_kpe"; then
         l_kpfile="/etc/sysctl.d/60-netipv6_sysctl.conf"
         IPV6F_CHK
      else
         l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
         KPF
      fi
   done
}
CIS_COMMANDS

setting 3.3.2 all review 'Ensure ICMP redirects are not accepted (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.conf.all.accept_redirects=0 net.ipv4.conf.default.accept_redirects=0 net.ipv6.conf.all.accept_redirects=0 net.ipv6.conf.default.accept_redirects=0"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   IPV6F_CHK()
   {
      l_ipv6s=""
      grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl -- '^\h*(kernelopts=|linux|kernel)' {} \;)
      if [ -s "$grubfile" ]; then
         ! grep -P -- "^\h*(kernelopts=|linux|kernel)" "$grubfile" | grep -vq -- ipv6.disable=1 && l_ipv6s="disabled"
      fi
      if grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         sysctl net.ipv6.conf.all.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" && \
         sysctl net.ipv6.conf.default.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$"; then
         l_ipv6s="disabled"
      fi
      if [ -n "$l_ipv6s" ]; then
         echo -e "\n - IPv6 is disabled on the system, \"$l_kpname\" is not applicable"
      else
         KPF
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      if grep -q '^net.ipv6.' <<< "$l_kpe"; then
         l_kpfile="/etc/sysctl.d/60-netipv6_sysctl.conf"
         IPV6F_CHK
      else
         l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
         KPF
      fi
   done
}
CIS_COMMANDS

setting 3.3.3 all review 'Ensure secure ICMP redirects are not accepted (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.conf.default.secure_redirects=0 net.ipv4.conf.all.secure_redirects=0"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.3.4 all review 'Ensure suspicious packets are logged (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.conf.all.log_martians=1 net.ipv4.conf.default.log_martians=1"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.3.5 all review 'Ensure broadcast ICMP requests are ignored (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.icmp_echo_ignore_broadcasts=1"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.3.6 all review 'Ensure bogus ICMP responses are ignored (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.icmp_ignore_bogus_error_responses=1"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.3.7 all review 'Ensure Reverse Path Filtering is enabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.conf.all.rp_filter=1 net.ipv4.conf.default.rp_filter=1"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.3.8 all review 'Ensure TCP SYN Cookies is enabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv4.tcp_syncookies=1"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      KPF
   done
}
CIS_COMMANDS

setting 3.3.9 all review 'Ensure IPv6 router advertisements are not accepted (Automated)' 'a long script had wrapped lines; computers that get their IPv6 address automatically can lose it; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_parlist="net.ipv6.conf.all.accept_ra=0 net.ipv6.conf.default.accept_ra=0"
   l_searchloc="/run/sysctl.d/*.conf /etc/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /lib/sysctl.d/*.conf /etc/sysctl.conf $([ -f /etc/default/ufw ] && awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   KPF()
   {
      # comment out incorrect parameter(s) in kernel parameter file(s)
      l_fafile="$(grep -s -- "^\s*$l_kpname" $l_searchloc | grep -Pv --"\h*=\h*$l_kpvalue\b\h*" | awk -F: '{print $1}')"
      for l_bkpf in $l_fafile; do
         echo -e "\n - Commenting out \"$l_kpname\" in \"$l_bkpf\""
         sed -ri "/$l_kpname/s/^/# /" "$l_bkpf"
      done
      # Set correct parameter in a kernel parameter file
      if ! grep -Pslq -- "^\h*$l_kpname\h*=\h*$l_kpvalue\b\h*(#.*)?$" $l_searchloc; then
         echo -e "\n - Setting \"$l_kpname\" to \"$l_kpvalue\" in \"$l_kpfile\""
         echo "$l_kpname = $l_kpvalue" >> "$l_kpfile"
      fi
      # Set correct parameter in active kernel parameters
      l_krp="$(sysctl "$l_kpname" | awk -F= '{print $2}' | xargs)"
      if [ "$l_krp" != "$l_kpvalue" ]; then
         echo -e "\n - Updating \"$l_kpname\" to \"$l_kpvalue\" in the active kernel parameters"
         sysctl -w "$l_kpname=$l_kpvalue"
         sysctl -w "$(awk -F'.' '{print $1"."$2".route.flush=1"}' <<< "$l_kpname")"
      fi
   }
   IPV6F_CHK()
   {
      l_ipv6s=""
      grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl -- '^\h*(kernelopts=|linux|kernel)' {} \;)
      if [ -s "$grubfile" ]; then
         ! grep -P -- "^\h*(kernelopts=|linux|kernel)" "$grubfile" | grep -vq -- ipv6.disable=1 && l_ipv6s="disabled"
      fi
      if grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$" $l_searchloc && \
         sysctl net.ipv6.conf.all.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.all\.disable_ipv6\h*=\h*1\h*(#.*)?$" && \
         sysctl net.ipv6.conf.default.disable_ipv6 | grep -Pqs --"^\h*net\.ipv6\.conf\.default\.disable_ipv6\h*=\h*1\h*(#.*)?$"; then
         l_ipv6s="disabled"
      fi
      if [ -n "$l_ipv6s" ]; then
         echo -e "\n - IPv6 is disabled on the system, \"$l_kpname\" is not applicable"
      else
         KPF
      fi
   }
   for l_kpe in $l_parlist; do
      l_kpname="$(awk -F= '{print $1}' <<< "$l_kpe")"
      l_kpvalue="$(awk -F= '{print $2}' <<< "$l_kpe")"
      if grep -q '^net.ipv6.' <<< "$l_kpe"; then
         l_kpfile="/etc/sysctl.d/60-netipv6_sysctl.conf"
         IPV6F_CHK
      else
         l_kpfile="/etc/sysctl.d/60-netipv4_sysctl.conf"
         KPF
      fi
   done
}
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present ufw
CIS_CHECK
setting 3.5.1.1 all ready 'Ensure ufw is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y ufw
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent iptables-persistent
CIS_CHECK
setting 3.5.1.2 all review 'Ensure iptables-persistent is not installed with ufw (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y iptables-persistent
:
CIS_COMMANDS

setting 3.5.1.3 all review 'Ensure ufw service is enabled (Automated)' 'part of it is file content or output, not a command; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask ufw.service

systemctl --now enable ufw.service
active

ufw enable
:
CIS_COMMANDS

setting 3.5.1.4 all review 'Ensure ufw loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw allow in on lo
ufw allow out on lo
ufw deny in from 127.0.0.0/8
ufw deny in from ::1
:
CIS_COMMANDS

setting 3.5.1.5 all review 'Ensure ufw outbound connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw allow out on all
:
CIS_COMMANDS

setting 3.5.1.6 all review 'Ensure ufw firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw allow in <port>/<tcp or udp protocol>
:
CIS_COMMANDS

setting 3.5.1.7 all review 'Ensure ufw default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw default deny incoming
ufw default deny outgoing
ufw default deny routed
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nftables
CIS_CHECK
setting 3.5.2.1 all ready 'Ensure nftables is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y nftables
:
CIS_COMMANDS

setting 3.5.2.2 all review 'Ensure ufw is uninstalled or disabled with nftables (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y ufw

ufw disable
:
CIS_COMMANDS

setting 3.5.2.3 all review 'Ensure iptables are flushed with nftables (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -F

ip6tables -F
:
CIS_COMMANDS

setting 3.5.2.4 all review 'Ensure a nftables table exists (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create table inet <table name>

nft create table inet filter
:
CIS_COMMANDS

setting 3.5.2.5 all review 'Ensure nftables base chains exist (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }

nft create chain inet filter input { type filter hook input priority 0 \; }
nft create chain inet filter forward { type filter hook forward priority 0 \; }
nft create chain inet filter output { type filter hook output priority 0 \;
}
:
CIS_COMMANDS

setting 3.5.2.6 all review 'Ensure nftables loopback traffic is configured (Automated)' 'it has alternatives or conditions; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input iif lo accept
nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop

nft add rule inet filter input ip6 saddr ::1 counter drop
:
CIS_COMMANDS

setting 3.5.2.7 all review 'Ensure nftables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input ip protocol tcp ct state established accept
nft add rule inet filter input ip protocol udp ct state established accept
nft add rule inet filter input ip protocol icmp ct state established accept
nft add rule inet filter output ip protocol tcp ct state new,related,established accept
nft add rule inet filter output ip protocol udp ct state new,related,established accept
nft add rule inet filter output ip protocol icmp ct state new,related,established accept
:
CIS_COMMANDS

setting 3.5.2.8 all review 'Ensure nftables default deny firewall policy (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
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
setting 3.5.2.9 all review 'Ensure nftables service is enabled (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl enable nftables
:
CIS_COMMANDS

setting 3.5.2.10 all review 'Ensure nftables rules are permanent (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
vi /etc/nftables.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present iptables iptables-persistent
CIS_CHECK
setting 3.5.3.1.1 all review 'Ensure iptables packages are installed (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
apt install -y iptables iptables-persistent
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nftables
CIS_CHECK
setting 3.5.3.1.2 all review 'Ensure nftables is not installed with iptables (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y nftables
:
CIS_COMMANDS

setting 3.5.3.1.3 all review 'Ensure ufw is uninstalled or disabled with iptables (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
apt purge -y ufw

ufw disable
systemctl stop ufw
systemctl mask ufw
:
CIS_COMMANDS

setting 3.5.3.2.1 all review 'Ensure iptables default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.5.3.2.2 all review 'Ensure iptables loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j DROP
:
CIS_COMMANDS

setting 3.5.3.2.3 all review 'Ensure iptables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.2.4 all review 'Ensure iptables firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.3.1 all review 'Ensure ip6tables default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.5.3.3.2 all review 'Ensure ip6tables loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -i lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT
ip6tables -A INPUT -s ::1 -j DROP
:
CIS_COMMANDS

setting 3.5.3.3.3 all review 'Ensure ip6tables outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.5.3.3.4 all review 'Ensure ip6tables firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 4.1.4.11 all review 'Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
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
cis_pkg present systemd-journal-remote
CIS_CHECK
setting 4.2.1.1.1 all ready 'Ensure systemd-journal-remote is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y systemd-journal-remote
:
CIS_COMMANDS

setting 4.2.1.1.2 all review 'Ensure systemd-journal-remote is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journal-upload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled systemd-journal-upload.service
cis_svc running systemd-journal-upload.service
CIS_CHECK
setting 4.2.1.1.3 all review 'Ensure systemd-journal-remote is enabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl --now enable systemd-journal-upload.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled systemd-journal-remote.socket
cis_svc stopped systemd-journal-remote.socket
CIS_CHECK
setting 4.2.1.1.4 all ready 'Ensure journald is not configured to recieve logs from a remote client (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable systemd-journal-remote.socket
:
CIS_COMMANDS

setting 4.2.1.3 all review 'Ensure journald is configured to compress large log files (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald
:
CIS_COMMANDS

setting 4.2.1.4 all review 'Ensure journald is configured to write logfiles to persistent disk (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald
:
CIS_COMMANDS

setting 4.2.1.5 all review 'Ensure journald is not configured to send logs to rsyslog (Manual)' 'CIS marks it as Manual; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
CIS_CHECK
setting 4.2.2.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 4.2.2.2 all ready 'Ensure rsyslog service is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable rsyslog
:
CIS_COMMANDS

setting 4.2.2.3 all review 'Ensure journald is configured to send logs to rsyslog (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.2.4 all review 'Ensure rsyslog default file permissions are configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.2.5 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.2.6 all review 'Ensure rsyslog is configured to send logs to a remote log host (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.2.7 all review 'Ensure rsyslog is not configured to receive logs from a remote client (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.3 all review 'Ensure all logfiles have appropriate permissions and ownership (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   echo -e "\n- Start remediation - logfiles have appropriate permissions and ownership"
   find /var/log -type f | while read -r fname; do
      bname="$(basename "$fname")"
      case "$bname" in
         lastlog | lastlog.* | wtmp | wtmp.* | btmp | btmp.*)
            ! stat -Lc "%a" "$fname" | grep -Pq --'^\h*[0,2,4,6][0,2,4,6][0,4]\h*$' && echo -e "- changing mode on \"$fname\"" && chmod ug-x,o-wx "$fname"
            ! stat -Lc "%U" "$fname" | grep -Pq -- '^\h*root\h*$' && echo -e "- changing owner on \"$fname\"" && chown root "$fname"
            ! stat -Lc "%G" "$fname" | grep -Pq -- '^\h*(utmp|root)\h*$' && echo -e "- changing group on \"$fname\"" && chgrp root "$fname"
            ;;
         secure | auth.log)
            ! stat -Lc "%a" "$fname" | grep -Pq -- '^\h*[0,2,4,6][0,4]0\h*$' && echo -e "- changing mode on \"$fname\"" && chmod u-x,g-wx,o-rwx "$fname"
            ! stat -Lc "%U" "$fname" | grep -Pq -- '^\h*(syslog|root)\h*$' && echo -e "- changing owner on \"$fname\"" && chown root "$fname"
            ! stat -Lc "%G" "$fname" | grep -Pq -- '^\h*(adm|root)\h*$' && echo -e "- changing group on \"$fname\"" && chgrp root "$fname"
            ;;
         SSSD | sssd)
            ! stat -Lc "%a" "$fname" | grep -Pq --'^\h*[0,2,4,6][0,2,4,6]0\h*$' && echo -e "- changing mode on \"$fname\"" && chmod ug-x,o-rwx "$fname"
            ! stat -Lc "%U" "$fname" | grep -Piq -- '^\h*(SSSD|root)\h*$' && echo -e "- changing owner on \"$fname\"" && chown root "$fname"
            ! stat -Lc "%G" "$fname" | grep -Piq -- '^\h*(SSSD|root)\h*$' && echo -e "- changing group on \"$fname\"" && chgrp root "$fname"
            ;;
         gdm | gdm3)
            ! stat -Lc "%a" "$fname" | grep -Pq --'^\h*[0,2,4,6][0,2,4,6]0\h*$' && echo -e "- changing mode on \"$fname\"" && chmod ug-x,o-rwx
            ! stat -Lc "%U" "$fname" | grep -Pq -- '^\h*root\h*$' && echo -e "- changing owner on \"$fname\"" && chown root "$fname"
            ! stat -Lc "%G" "$fname" | grep -Pq -- '^\h*(gdm3?|root)\h*$' && echo -e "- changing group on \"$fname\"" && chgrp root "$fname"
            ;;
         *.journal)
            ! stat -Lc "%a" "$fname" | grep -Pq -- '^\h*[0,2,4,6][0,4]0\h*$' && echo -e "- changing mode on \"$fname\"" && chmod u-x,g-wx,o-rwx "$fname"
            ! stat -Lc "%U" "$fname" | grep -Pq -- '^\h*root\h*$' && echo -e "- changing owner on \"$fname\"" && chown root "$fname"
            ! stat -Lc "%G" "$fname" | grep -Pq -- '^\h*(systemd-journal|root)\h*$' && echo -e "- changing group on \"$fname\"" && chgrp root "$fname"
            ;;
         *)
            ! stat -Lc "%a" "$fname" | grep -Pq -- '^\h*[0,2,4,6][0,4]0\h*$' && echo -e "- changing mode on \"$fname\"" && chmod u-x,g-wx,o-rwx "$fname"
            ! stat -Lc "%U" "$fname" | grep -Pq -- '^\h*(syslog|root)\h*$' && echo -e "- changing owner on \"$fname\"" && chown root "$fname"
            ! stat -Lc "%G" "$fname" | grep -Pq -- '^\h*(adm|root)\h*$' && echo -e "- changing group on \"$fname\"" && chgrp root "$fname"
            ;;
      esac
   done
   echo -e "- End remediation - logfiles have appropriate permissions and ownership\n"
}
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled cron
cis_svc running cron
CIS_CHECK
setting 5.1.1 all ready 'Ensure cron daemon is enabled and running (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable cron
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/crontab
cis_mode og-rwx /etc/crontab
CIS_CHECK
setting 5.1.2 all ready 'Ensure permissions on /etc/crontab are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.hourly/
cis_mode og-rwx /etc/cron.hourly/
CIS_CHECK
setting 5.1.3 all ready 'Ensure permissions on /etc/cron.hourly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.daily/
cis_mode og-rwx /etc/cron.daily/
CIS_CHECK
setting 5.1.4 all ready 'Ensure permissions on /etc/cron.daily are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily/
chmod og-rwx /etc/cron.daily/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.weekly/
cis_mode og-rwx /etc/cron.weekly/
CIS_CHECK
setting 5.1.5 all ready 'Ensure permissions on /etc/cron.weekly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.monthly/
cis_mode og-rwx /etc/cron.monthly/
CIS_CHECK
setting 5.1.6 all ready 'Ensure permissions on /etc/cron.monthly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly/
chmod og-rwx /etc/cron.monthly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.d/
cis_mode og-rwx /etc/cron.d/
CIS_CHECK
setting 5.1.7 all ready 'Ensure permissions on /etc/cron.d are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d/
chmod og-rwx /etc/cron.d/
:
CIS_COMMANDS

setting 5.1.8 all ready 'Ensure cron is restricted to authorized users (Automated)' '' <<'CIS_COMMANDS'
set -e
rm /etc/cron.deny

touch /etc/cron.allow

chmod g-wx,o-rwx /etc/cron.allow
chown root:root /etc/cron.allow
:
CIS_COMMANDS

setting 5.1.9 all ready 'Ensure at is restricted to authorized users (Automated)' '' <<'CIS_COMMANDS'
set -e
rm /etc/at.deny

touch /etc/at.allow

chmod g-wx,o-rwx /etc/at.allow
chown root:root /etc/at.allow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/ssh/sshd_config
cis_mode og-rwx /etc/ssh/sshd_config
CIS_CHECK
setting 5.2.1 all ready 'Ensure permissions on /etc/ssh/sshd_config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config
chmod og-rwx /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 5.2.2 all review 'Ensure permissions on SSH private host key files are configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_skgn="ssh_keys" # Group designated to own openSSH keys
   l_skgid="$(awk -F: '($1 == "'"$l_skgn"'"){print $3}' /etc/group)"
   awk '{print}' <<< "$(find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec stat -L -c "%n %#a %U %G %g" {} +)" | (while read -r  l_file l_mode l_owner l_group l_gid; do
      [ -n "$l_skgid" ] && l_cga="$l_skgn" || l_cga="root"
      [ "$l_gid" = "$l_skgid" ] && l_pmask="0137" || l_pmask="0177"
      l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
      if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
         echo -e " - File: \"$l_file\" is mode \"$l_mode\" changing to mode: \"$l_maxperm\""
         if [ -n "$l_skgid" ]; then
            chmod u-x,g-wx,o-rwx "$l_file"
         else
            chmod u-x,go-rwx "$l_file"
         fi
      fi
      if [ "$l_owner" != "root" ]; then
         echo -e " - File: \"$l_file\" is owned by: \"$l_owner\" changing owner to \"root\""
         chown root "$l_file"
      fi
      if [ "$l_group" != "root" ] && [ "$l_gid" != "$l_skgid" ]; then
         echo -e " - File: \"$l_file\" is owned by group \"$l_group\" should belong to group \"$l_cga\""
         chgrp "$l_cga" "$l_file"
      fi
   done
   )
}
CIS_COMMANDS

setting 5.2.3 all ready 'Ensure permissions on SSH public host key files are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod u-x,go-wx {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 5.3.1 all review 'Ensure sudo is installed (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
apt install -y sudo
:
CIS_COMMANDS

setting 5.3.7 all review 'Ensure access to the su command is restricted (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpam-pwquality
CIS_CHECK
setting 5.4.1 all review 'Ensure password creation requirements are configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
apt install -y libpam-pwquality
:
CIS_COMMANDS

setting 5.4.2 all review 'Ensure lockout for failed password attempts is configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
here are the per-package modules (the "Primary" block)
auth    required                        pam_faillock.so preauth # Added to enable faillock
auth    [success=1 default=ignore]      pam_unix.so nullok
auth    [default=die]                   pam_faillock.so authfail # Added to enable faillock
auth    sufficient                      pam_faillock.so authsucc # Added to enable faillock
here's the fallback if no module succeeds
auth    requisite                       pam_deny.so
prime the stack with a positive return value if there isn't one already;
this avoids us returning an error just because nothing sets a success code
since the modules above will each just jump around
auth    required                        pam_permit.so
and here are more per-package modules (the "Additional" block)
auth    optional                        pam_cap.so
end of pam-auth-update config
:
CIS_COMMANDS

setting 5.4.5 all review 'Ensure all current passwords uses the configured hashing algorithm (Manual)' 'CIS marks it as Manual; a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   awk -F: -v UID_MIN="${UID_MIN}" '( $3 >= UID_MIN && $1 != "nfsnobody" ) { print $1 }' /etc/passwd | xargs -n 1 chage -d 0
}
CIS_COMMANDS

setting 5.5.1.1 all review 'Ensure minimum days between password changes is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays 1 <user>
:
CIS_COMMANDS

setting 5.5.1.2 all review 'Ensure password expiration is 365 days or less (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 365 <user>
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

setting 5.5.2 all review 'Ensure system accounts are secured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(which nologin) <user>

usermod -L <user>

awk -F: '$1!~/(root|sync|shutdown|halt|^\+)/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!~/((\/usr)?\/sbin\/nologin)/ && $7!~/(\/bin)?\/false/ {print $1}' /etc/passwd | while read -r user; do usermod -s "$(which nologin)" "$user";
done

awk -F: '($1!~/(root|^\+)/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!~/LK?/) {print $1}' | while read -r user; do usermod -L "$user";
done
:
CIS_COMMANDS

setting 5.5.3 all review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 5.5.4 all review 'Ensure default user umask is 027 or more restrictive (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b|[0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bash.bashrc* || true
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

setting 6.1.5 all review 'Ensure permissions on /etc/shadow are configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/shadow
  -OR-
chown root:root /etc/shadow

chmod u-x,g-wx,o-rwx /etc/shadow
:
CIS_COMMANDS

setting 6.1.6 all review 'Ensure permissions on /etc/shadow- are configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/shadow-
  -OR-
chown root:root /etc/shadow-

chmod u-x,g-wx,o-rwx /etc/shadow-
:
CIS_COMMANDS

setting 6.1.7 all review 'Ensure permissions on /etc/gshadow are configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/gshadow
  -OR-
chown root:root /etc/gshadow

chmod u-x,g-wx,o-rwx /etc/gshadow
:
CIS_COMMANDS

setting 6.1.8 all review 'Ensure permissions on /etc/gshadow- are configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/gshadow-
  -OR-
chown root:root /etc/gshadow-

chmod u-x,g-wx,o-rwx /etc/gshadow-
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

setting 6.2.11 all review 'Ensure local interactive user home directories exist (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | while read -r user home; do
      if [ ! -d "$home" ]; then
         echo -e "\n- User \"$user\" home directory \"$home\" doesn't exist\n- creating home directory \"$home\"\n"
         mkdir "$home"
         chmod g-w,o-wrx "$home"
         chown "$user" "$home"
      fi
   done
}
CIS_COMMANDS

setting 6.2.12 all review 'Ensure local interactive users own their home directories (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   output=""
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | while read -r user home; do
      owner="$(stat -L -c "%U" "$home")"
      if [ "$owner" != "$user" ]; then
         echo -e "\n- User \"$user\" home directory \"$home\" is owned by user \"$owner\"\n  - changing ownership to \"$user\"\n"
         chown "$user" "$home"
      fi
   done
}
CIS_COMMANDS

setting 6.2.13 all review 'Ensure local interactive user home directories are mode 750 or more restrictive (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
  perm_mask='0027'
   maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | (while read -r user home; do
      mode=$( stat -L -c '%#a' "$home" )
      if [ $(( $mode & $perm_mask )) -gt 0 ]; then
         echo -e "- modifying User $user home directory: \"$home\"\n-removing excessive permissions from current mode of \"$mode\""
         chmod g-w,o-rwx "$home"
      fi
   done
    )
}
CIS_COMMANDS

setting 6.2.14 all review 'Ensure no local interactive user has .netrc files (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   perm_mask='0177'
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | while read -r user home; do
      if [ -f "$home/.netrc" ]; then
         echo -e "\n- User \"$user\" file: \"$home/.netrc\" exists\n -removing file: \"$home/.netrc\"\n"
         rm -f "$home/.netrc"
      fi
   done
}
CIS_COMMANDS

setting 6.2.15 all review 'Ensure no local interactive user has .forward files (Automated)' 'a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   output=""
   fname=".forward"
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | (while read -r user home; do
      if [ -f "$home/$fname" ]; then
         echo -e "$output\n- User \"$user\" file: \"$home/$fname\" exists\n - removing file: \"$home/$fname\"\n"
         rm -r "$home/$fname"
      fi
   done
   )
}
CIS_COMMANDS

setting 6.2.16 all review 'Ensure no local interactive user has .rhosts files (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   perm_mask='0177'
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | while read -r user home; do
      if [ -f "$home/.rhosts" ]; then
         echo -e "\n- User \"$user\" file: \"$home/.rhosts\" exists\n -removing file: \"$home/.rhosts\"\n"
         rm -f "$home/.rhosts"
      fi
   done
}
CIS_COMMANDS

setting 6.2.17 all review 'Ensure local interactive user dot files are not group or world writable (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   perm_mask='0022'
   valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"
   awk -v pat="$valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | while read -r user home; do
      find "$home" -type f -name '.*' | while read -r dfile; do
         mode=$( stat -L -c '%#a' "$dfile" )
         if [ $(( $mode & $perm_mask )) -gt 0 ]; then
            echo -e "\n- Modifying User \"$user\" file: \"$dfile\"\n-removing group and other write permissions"
            chmod go-w "$dfile"
         fi
      done
   done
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
