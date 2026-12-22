#!/usr/bin/env bash
# CIS Ubuntu Linux 26.04 LTS Benchmark v1.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_ubuntu_linux_26_04_lts_v1.sh                             list the settings, change nothing
#   ./l1_ubuntu_linux_26_04_lts_v1.sh --show                      list them with their commands and checks
#   ./l1_ubuntu_linux_26_04_lts_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./l1_ubuntu_linux_26_04_lts_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./l1_ubuntu_linux_26_04_lts_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./l1_ubuntu_linux_26_04_lts_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./l1_ubuntu_linux_26_04_lts_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ubuntu'; WANT_VERSION='26.04'
NAME='l1_ubuntu_linux_26_04_lts_v1'; PRODUCT='Ubuntu Linux 26.04 LTS'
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

TOTAL=253; seen=0; LIVE=0; CLEAR=""; COLS=80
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
cis_has_lines /etc/modprobe.d/60-cramfs.conf "install cramfs /bin/false"
cis_has_lines /etc/modprobe.d/60-cramfs.conf "blacklist cramfs"
CIS_CHECK
setting 1.1.1.1 all ready 'Ensure cramfs kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r cramfs 2>/dev/null || true
rmmod cramfs 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-cramfs.conf "install cramfs /bin/false"

cis_add_lines /etc/modprobe.d/60-cramfs.conf "blacklist cramfs"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-freevxfs.conf "install freevxfs /bin/false"
cis_has_lines /etc/modprobe.d/60-freevxfs.conf "blacklist freevxfs"
CIS_CHECK
setting 1.1.1.2 all ready 'Ensure freevxfs kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r freevxfs 2>/dev/null || true
rmmod freevxfs 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-freevxfs.conf "install freevxfs /bin/false"

cis_add_lines /etc/modprobe.d/60-freevxfs.conf "blacklist freevxfs"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-hfs.conf "install hfs /bin/false"
cis_has_lines /etc/modprobe.d/60-hfs.conf "blacklist hfs"
CIS_CHECK
setting 1.1.1.3 all ready 'Ensure hfs kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r hfs 2>/dev/null || true
rmmod hfs 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-hfs.conf "install hfs /bin/false"

cis_add_lines /etc/modprobe.d/60-hfs.conf "blacklist hfs"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-hfsplus.conf "install hfsplus /bin/false"
cis_has_lines /etc/modprobe.d/60-hfsplus.conf "blacklist hfsplus"
CIS_CHECK
setting 1.1.1.4 all ready 'Ensure hfsplus kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r hfsplus 2>/dev/null || true
rmmod hfsplus 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-hfsplus.conf "install hfsplus /bin/false"

cis_add_lines /etc/modprobe.d/60-hfsplus.conf "blacklist hfsplus"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-jffs2.conf "install jffs2 /bin/false"
cis_has_lines /etc/modprobe.d/60-jffs2.conf "blacklist jffs2"
CIS_CHECK
setting 1.1.1.5 all ready 'Ensure jffs2 kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r jffs2 2>/dev/null || true
rmmod jffs2 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-jffs2.conf "install jffs2 /bin/false"

cis_add_lines /etc/modprobe.d/60-jffs2.conf "blacklist jffs2"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-firewire-core.conf "install firewire-core /bin/false"
cis_has_lines /etc/modprobe.d/60-firewire-core.conf "blacklist firewire-core"
CIS_CHECK
setting 1.1.1.9 server ready 'Ensure firewire-core kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r firewire-core 2>/dev/null || true
rmmod firewire-core 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-firewire-core.conf "install firewire-core /bin/false"

cis_add_lines /etc/modprobe.d/60-firewire-core.conf "blacklist firewire-core"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-usb-storage.conf "install usb_storage /bin/false"
cis_has_lines /etc/modprobe.d/60-usb-storage.conf "blacklist usb_storage"
CIS_CHECK
setting 1.1.1.10 server review 'Ensure usb-storage kernel module is not available (Automated)' 'USB drives stop working' <<'CIS_COMMANDS'
set -e
modprobe -r usb-storage 2>/dev/null || true
rmmod usb-storage 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-usb-storage.conf "install usb_storage /bin/false"

cis_add_lines /etc/modprobe.d/60-usb-storage.conf "blacklist usb_storage"
:
CIS_COMMANDS

setting 1.1.1.11 all review 'Ensure unused filesystems kernel modules are not available (Manual)' 'CIS marks it as Manual; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
modprobe -r gfs2 2>/dev/null || true
rmmod gfs2 2>/dev/null || true

cis_add_lines /etc/modprobe.d/gfs2.conf "blacklist gfs2" "install gfs2 /bin/false"

#!/usr/bin/env bash
{
   a_output2=(); a_output3=(); l_dl="" # Initialize arrays and clear variables
   l_mod_name="gfs2" # set module name
   l_mod_type="fs" # set module type
   l_mod_path="$(readlink -f /usr/lib/modules/**/kernel/$l_mod_type || readlink -f /lib/modules/**/kernel/$l_mod_type)"
   f_module_fix()
   {
      l_dl="y" # Set to ignore duplicate checks
      a_showconfig=() # Create array with modprobe output
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_name" &> /dev/null; then # Check if the module is currently loaded
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null || true
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         [[ "$l_mod_name" =~ overlay ]] && l_mod_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         echo -e " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked tmp.mount
CIS_CHECK
setting 1.1.2.1.1 all review 'Ensure /tmp is tmpfs or a separate partition (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl unmask tmp.mount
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

check_for <<'CIS_CHECK'
cis_owner root root /absolute/path/to/file
cis_mode u-x,go-wx /absolute/path/to/file
cis_owner root root /usr/share/keyrings/debian-archive-trixie-security-automatic.gpg
cis_mode u-x,go-wx /usr/share/keyrings/debian-archive-trixie-security-automatic.gpg
CIS_CHECK
setting 1.2.1.3 all review 'Ensure access to gpg key files are configured (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root "/absolute/path/to/file"
chmod  u-x,go-wx "/absolute/path/to/file"

chown root:root /usr/share/keyrings/debian-archive-trixie-security-automatic.gpg
chmod  u-x,go-wx /usr/share/keyrings/debian-archive-trixie-security-automatic.gpg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/apt/trusted.gpg.d
cis_mode u=rwx,g=rx,o=rx /etc/apt/trusted.gpg.d
CIS_CHECK
setting 1.2.1.4 all ready 'Ensure access to /etc/apt/trusted.gpg.d directory is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/apt/trusted.gpg.d
chmod u=rwx,g=rx,o=rx /etc/apt/trusted.gpg.d
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/apt/auth.conf.d
cis_mode u=rwx,g=rx,o=rx /etc/apt/auth.conf.d
CIS_CHECK
setting 1.2.1.5 all ready 'Ensure access to /etc/apt/auth.conf.d directory is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/apt/auth.conf.d
chmod u=rwx,g=rx,o=rx /etc/apt/auth.conf.d
:
CIS_COMMANDS

setting 1.2.1.6 all ready 'Ensure access to files in the /etc/apt/auth.conf.d/ directory is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /etc/apt/auth.conf.d/ ] || compgen -G '/etc/apt/auth.conf.d/*' > /dev/null; then
   chown root:root /etc/apt/auth.conf.d/*
   chmod u-x,g-wx,o-rwx /etc/apt/auth.conf.d/*
fi
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /usr/share/keyrings
cis_mode u=rwx,g=rx,o=rx /usr/share/keyrings
CIS_CHECK
setting 1.2.1.7 all ready 'Ensure access to /usr/share/keyrings directory is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /usr/share/keyrings
chmod u=rwx,g=rx,o=rx /usr/share/keyrings
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/apt/sources.list.d
cis_mode u=rwx,g=rx,o=rx /etc/apt/sources.list.d
CIS_CHECK
setting 1.2.1.8 all ready 'Ensure access to /etc/apt/sources.list.d directory is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/apt/sources.list.d
chmod u=rwx,g=rx,o=rx /etc/apt/sources.list.d
:
CIS_COMMANDS

setting 1.2.1.9 all ready 'Ensure access to files in /etc/apt/sources.list.d are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /etc/apt/sources.list.d/ ] || compgen -G '/etc/apt/sources.list.d/*' > /dev/null; then
   chown root:root /etc/apt/sources.list.d/*
   chmod u-x,go-wx /etc/apt/sources.list.d/*
fi
:
CIS_COMMANDS

setting 1.2.1.12 all ready 'Ensure AllowInsecureRepositories is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/apt/apt.conf.d/99-no-insecure-repositories 'Acquire::AllowInsecureRepositories "0";'

apt-config dump | grep AllowInsecureRepositories
:
CIS_COMMANDS

setting 1.2.1.13 all ready 'Ensure AllowWeakRepositories is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/apt/apt.conf.d/99-no-insecure-repositories 'Acquire::AllowWeakRepositories "0";'

apt-config dump | grep AllowWeakRepositories
:
CIS_COMMANDS

setting 1.2.1.14 all ready 'Ensure AllowDowngradeToInsecureRepositories is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/apt/apt.conf.d/99-no-insecure-repositories 'Acquire::AllowDowngradeToInsecureRepositories "0";'

apt-config dump | grep AllowDowngradeToInsecureRepositories
:
CIS_COMMANDS

setting 1.2.1.15 all ready 'Ensure Acquire::Check-Date is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/apt/apt.conf.d/99-no-insecure-repositories 'Acquire::Check-Date "true";'

apt-config dump | grep -Psi -- 'Acquire::Check-Date'
:
CIS_COMMANDS

setting 1.2.2.1 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has alternatives or conditions; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
apt update

apt upgrade

apt dist-upgrade

if [ -f /var/run/reboot-required ]; then
     cat /var/run/reboot-required
  fi
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present apparmor apparmor-utils
CIS_CHECK
setting 1.3.1.1 all ready 'Ensure apparmor packages are installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y apparmor apparmor-utils
:
CIS_COMMANDS

setting 1.3.1.2 all review 'Ensure AppArmor is enabled (Automated)' 'a file has to be edited; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
reboot
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.apparmor_restrict_unprivileged_unconfined = 1"
cis_sysctl kernel.apparmor_restrict_unprivileged_unconfined 1
CIS_CHECK
setting 1.3.1.4 all ready 'Ensure kernel.apparmor_restrict_unprivileged_unconfined is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.apparmor_restrict_unprivileged_unconfined = 1"

sysctl -w kernel.apparmor_restrict_unprivileged_unconfined=1

sysctl --system
:
CIS_COMMANDS

setting 1.4.1 all review 'Ensure bootloader password is set (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub-mkpasswd-pbkdf2 --iteration-count=600000 --salt=64
Enter password: <password>
Reenter password: <password>
PBKDF2 hash of your password is <encrypted-password>

update-grub
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /boot/grub/grub.cfg
cis_mode u-x,go-rwx /boot/grub/grub.cfg
CIS_CHECK
setting 1.4.2 all ready 'Ensure access to bootloader config is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /boot/grub/grub.cfg
chmod u-x,go-rwx /boot/grub/grub.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl fs.protected_hardlinks 1
CIS_CHECK
setting 1.5.1 all ready 'Ensure fs.protected_hardlinks is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="fs.protected_hardlinks" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-fs_sysctl.conf "fs.protected_hardlinks = 1"

sysctl --system
CIS_COMMANDS

setting 1.5.3 all review 'Ensure kernel.yama.ptrace_scope is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="kernel.yama.ptrace_scope" l_value="(1|2|3)"
   l_grep="${l_option//./(\\.|\\/)}"; a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Pios '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[4-9]|[1-9][0-9]+)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.yama.ptrace_scope = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl fs.suid_dumpable 0
CIS_CHECK
setting 1.5.4 all ready 'Ensure fs.suid_dumpable is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="fs.suid_dumpable" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-fs_sysctl.conf "fs.suid_dumpable = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.dmesg_restrict 1
CIS_CHECK
setting 1.5.5 all ready 'Ensure kernel.dmesg_restrict is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="kernel.dmesg_restrict" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.dmesg_restrict = 1"

sysctl --system
CIS_COMMANDS

setting 1.5.6 all review 'Ensure prelink is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
prelink -ua

apt purge -y prelink
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped apport.service
cis_svc masked apport.service
cis_pkg absent apport
CIS_CHECK
setting 1.5.7 all review 'Ensure Automatic Error Reporting is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop apport.service
systemctl mask apport.service

apt purge -y apport
:
CIS_COMMANDS

setting 1.5.8 all review 'Ensure kernel.kptr_restrict is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="kernel.kptr_restrict" l_value="(1|2)"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Pios '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Pios '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[3-9]|[1-9][0-9]+)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.kptr_restrict = 2"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.randomize_va_space 2
CIS_CHECK
setting 1.5.9 all ready 'Ensure kernel.randomize_va_space is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="kernel.randomize_va_space" l_value="2"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*([01]|[3-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.randomize_va_space = 2"

sysctl --system
CIS_COMMANDS

setting 1.5.10 all ready 'Ensure core file size is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
shopt -s nullglob
sed -ri '/^\s*[^#\n\r]+\s+hard\s+core\s+([1-9][0-9]*)/s/^/# /' /etc/security/limits.conf  /etc/security/limits.d/*

cis_add_lines /etc/security/limits.d/60-limits.conf "* hard core 0"
:
CIS_COMMANDS

setting 1.5.11 all review 'Ensure systemd-coredump ProcessSizeMax is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_block="Coredump" l_option="ProcessSizeMax" l_value="0"
   while IFS= read -r -d $'\0' l_file; do
      awk '/\['"$l_block"'\]/{a=1;next}/\[/{a=0}a' "$l_file" 2>/dev/null | \
      grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' | \
      grep -Pivq '^\h*'"$l_option"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*[Pp]rocess[Ss]ize[Mm]ax\s*=/s/^/# /' "$l_file"
   done < <(find /etc/systemd/coredump.conf.d/ -type f -name '*.conf' -print0)
}

#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/coredump.conf.d/ ] && mkdir -p /etc/systemd/coredump.conf.d/
   l_file="/etc/systemd/coredump.conf.d/60-coredump.conf"
   if grep -Psq -- '^\h*\[Coredump\]' "$l_file"; then
      sed -ri '/^\s*\[Coredump\]/a ProcessSizeMax=0' "$l_file"
   else
      printf '%s\n' "" "[Coredump]" "ProcessSizeMax=0" >> "$l_file"
   fi
}

systemctl reload-or-restart systemd-coredump.socket
CIS_COMMANDS

setting 1.5.12 all review 'Ensure systemd-coredump Storage is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_block="Coredump" l_option="Storage" l_value="none"
   while IFS= read -r -d $'\0' l_file; do
      awk '/\['"$l_block"'\]/{a=1;next}/\[/{a=0}a' "$l_file" 2>/dev/null | \
      grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' | \
      grep -Pivq '^\h*'"$l_option"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*[Ss]torage\s*=/s/^/# /' "$l_file"
   done < <(find /etc/systemd/coredump.conf.d/ -type f -name '*.conf' -print0)
}

#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/coredump.conf.d/ ] && mkdir -p \
   /etc/systemd/coredump.conf.d/
   l_file="/etc/systemd/coredump.conf.d/60-coredump.conf"
   if grep -Psq -- '^\h*\[Coredump\]' "$l_file"; then
      sed -ri '/^\s*\[Coredump\]/a Storage=none' "$l_file"
   else
      printf '%s\n' "" "[Coredump]" "Storage=none" >> "$l_file"
   fi
}

systemctl reload-or-restart systemd-coredump.socket
CIS_COMMANDS

setting 1.6.1 all review 'Ensure /etc/motd is configured (Automated)' 'it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
grep -Psi -- "(\\\v|\\\r|\\\m|\\\s|\b$(grep '^ID=' /etc/os-release | cut -d= -f2 | sed -e 's/"//g')\b)" /etc/motd /etc/motd.d/* 2>/dev/null || true

rm /etc/motd
:
CIS_COMMANDS

setting 1.6.2 all ready 'Ensure /etc/issue is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.6.3 all ready 'Ensure /etc/issue.net is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.6.5 all review 'Ensure sshd warning Banner is configured (Automated)' 'a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"
:
CIS_COMMANDS

setting 1.6.6 all review 'Ensure access to /etc/motd is configured (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root </path/to/motd/file>
chmod u-x,go-wx </path/to/motd/file>

chown root:root $(readlink -e /etc/motd)
chmod u-x,go-wx $(readlink -e /etc/motd)

rm /etc/motd
:
CIS_COMMANDS

setting 1.6.7 all review 'Ensure access to /etc/issue is configured (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root <path/to/issue/file>
chmod u-x,go-wx <path/to/issue/file>

chown root:root $(readlink -e /etc/issue)
chmod u-x,go-wx $(readlink -e /etc/issue)
:
CIS_COMMANDS

setting 1.6.8 all ready 'Ensure access to /etc/issue.net is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue.net)
chmod u-x,go-wx $(readlink -e /etc/issue.net)
:
CIS_COMMANDS

setting 1.6.9 all review 'Ensure access to pam_motd file is configured (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root </path/to/motd/>
chmod u-x,go-wx </path/to/motd/>

chown root:root /run/motd.dynamic
chmod u-x,go-wx /run/motd.dynamic
:
CIS_COMMANDS

setting 1.6.10 all review 'Ensure access to sshd warning banner is configured (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root </path/to/sshd_banner>
chmod u-x,go-wx </path/to/sshd_banner>

chown root:root /etc/issue.net
chmod 644 /etc/issue.net
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped update-notifier-motd.service
cis_svc masked update-notifier-motd.service
CIS_CHECK
setting 1.6.11 all review 'Ensure update-notifier-motd.service is not in use (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl stop update-notifier-motd.service
systemctl mask update-notifier-motd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped update-notifier-motd.timer
cis_svc masked update-notifier-motd.timer
CIS_CHECK
setting 1.6.12 server review 'Ensure update-notifier-motd.timer is not in use (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl stop update-notifier-motd.timer
systemctl mask update-notifier-motd.timer
:
CIS_COMMANDS

setting 1.7.1 all review 'Ensure GDM login banner is configured (Automated)' 'a command was rejoined from several lines; a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}

[ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/

cis_add_lines /etc/dconf/db/local.d/locks/60-banner-message "/org/gnome/login-screen/banner-message-enable" "/org/gnome/login-screen/banner-message-text"

#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="banner-message-enable=" l_value="false"; f_key_file_fix
   l_parameter="banner-message-text=" l_value="(['\"]{2})?"; f_key_file_fix
}

#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-banner-message"
   l_banner="'Authorized uses only. All activity may be monitored and reported'"
   a_keyfile=("[org/gnome/login-screen]" "banner-message-enable=true" \
   "banner-message-text=$l_banner")
   if grep -Psq -- '^\h*\[org\/gnome\/login-screen\]' "$l_file"; then
      ! grep -Psiq -- '^\h*banner-message-enable=true\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/login-screen\]/a banner-message-enable=true' "$l_file"
      ! grep -Psiq -- '^\h*banner-message-text=[^#\n\r]+' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/login-screen\]/a banner-message-text='"$l_banner"'' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}

dconf update
CIS_COMMANDS

setting 1.7.2 all review 'Ensure GDM disable-user-list is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}

[ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/

cis_add_lines /etc/dconf/db/local.d/locks/60-login-screen "/org/gnome/login-screen/disable-user-list"

#!/usr/bin/env bash
{
   l_parameter="disable-user-list=" l_value="false"
   while IFS= read -r -d $'\0' l_file; do
      grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
      sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
   done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
}

#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-login-screen"
   a_keyfile=("[org/gnome/login-screen]" "disable-user-list=true")
   if grep -Psq -- '^\h*\[org\/gnome\/login-screen\]' "$l_file"; then
      ! grep -Psiq -- '^\h*disable-user-list=true\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/login-screen\]/a disable-user-list=true' "$l_file"
      grep -Psiq -- '^\h*disable-user-list=false\b' "$l_file" && \
      sed -ri 's/^\s*(disable-user-list=)(false).*$/\1true/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}

dconf update
CIS_COMMANDS

setting 1.7.3 all review 'Ensure GDM screen lock is configured (Automated)' 'a command was rejoined from several lines; a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}

[ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/

cis_add_lines /etc/dconf/db/local.d/locks/60-screensaver "/org/gnome/desktop/session/idle-delay" "/org/gnome/desktop/screensaver/lock-delay"

#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter\h+$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="idle-delay=uint32" l_value="(0|90[1-9]|9[1-9][0-9]|1[0-9]{3,})"; f_key_file_fix
   l_parameter="lock-delay=uint32" l_value="([6-9]|[1-9][0-9]+)"; f_key_file_fix
}

#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-screensaver"
   a_keyfile1=("[org/gnome/desktop/session]" "idle-delay=uint32 900")
   a_keyfile2=("[org/gnome/desktop/screensaver]" "lock-delay=uint32 5")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/session\]' "$l_file"; then
      ! grep -Psiq -- '^\h*idle-delay=' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/session\]/a idle-delay=uint32 900' "$l_file"
      grep -Psiq -- '^\h*idle-delay=uint32\h+(0|90[1-9]|9[1-9][0-9]|[1-9][0-9]{3,})\b' \
      "$l_file" && sed -ri 's/^\s*(idle-delay=uint32)\s+([0-9]|[1-9][0-9]+).*$/\1 900/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile1[@]}" >> "$l_file"
   fi
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/screensaver\]' "$l_file"; then
      ! grep -Psiq -- '^\h*lock-delay=' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/screensaver\]/a lock-delay=uint32 5' "$l_file"
      grep -Psiq -- '^\h*lock-delay=uint32\h+([6-9]|[1-9][0-9]+)\b' "$l_file" && \
      sed -ri 's/^\s*(lock-delay=uint32)\s+([6-9]|[1-9][0-9]+).*$/\1 5/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile2[@]}" >> "$l_file"
   fi
}

dconf update
CIS_COMMANDS

setting 1.7.4 server review 'Ensure GDM automount is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}

[ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/

printf '%s\n' "" "/org/gnome/desktop/media-handling/automount" \
"/org/gnome/desktop/media-handling/automount-open" >> \
/etc/dconf/db/local.d/locks/60-media-automount

#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="automount=" l_value="true"; f_key_file_fix
   l_parameter="automount-open=" l_value="true"; f_key_file_fix
}

#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-media-automount"
   a_keyfile=("[org/gnome/desktop/media-handling]" "automount=false" "automount-open=false")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file";
then
      ! grep -Psiq -- '^\h*automount-open=false\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a automount-open=false' "$l_file"
      ! grep -Psiq -- '^\h*automount=false\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a automount=false' "$l_file"
      grep -Psiq -- '^\h*automount=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount=)(true).*$/\1false/' "$l_file"
      grep -Psiq -- '^\h*automount-open=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount-open=)(true).*$/\1false/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}

dconf update
CIS_COMMANDS

setting 1.7.5 all review 'Ensure GDM autorun-never is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}

[ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/

printf '%s\n' "" "/org/gnome/desktop/media-handling/autorun-never" >> \
/etc/dconf/db/local.d/locks/60-media-autorun

#!/usr/bin/env bash
{
   l_parameter="autorun-never=" l_value="false"
   while IFS= read -r -d $'\0' l_file; do
      grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
      sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
   done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
}

#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-media-autorun"
   a_keyfile=("[org/gnome/desktop/media-handling]" "autorun-never=true")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file";
then
      ! grep -Psiq -- '^\h*autorun-never=true\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a autorun-never=true' "$l_file"
      grep -Psiq -- '^\h*autorun-never=false\b' "$l_file" && \
      sed -ri 's/^\s*(autorun-never=)(false).*$/\1true/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}

dconf update
CIS_COMMANDS

setting 1.7.6 all review 'Ensure XDMCP is not enabled (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
GDM configuration storage
#
See /usr/share/gdm/gdm.schemas for a list of available options.
[daemon]
# Uncomment the line below to force the login screen to use Xorg
#WaylandEnable=false
# Enabling automatic login
AutomaticLoginEnable = true
AutomaticLogin = user1
# Enabling timed login
TimedLoginEnable = true
TimedLogin = user1
TimedLoginDelay = 10
[security]
[xdmcp]
Enable=true <- **This line should be removed or commented out**
[chooser]
[debug]
# Uncomment the line below to turn on debugging
# More verbose logs
# Additionally lets the X server dump core if it crashes
#Enable=true
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped autofs.service
cis_pkg absent autofs
cis_svc stopped autofs.service
cis_svc masked autofs.service
CIS_CHECK
setting 2.1.1 server review 'Ensure autofs services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop autofs.service
apt purge -y autofs

systemctl stop autofs.service
systemctl mask autofs.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped avahi-daemon.socket avahi-daemon.service
cis_pkg absent avahi-daemon
cis_svc stopped avahi-daemon.socket avahi-daemon.service
cis_svc masked avahi-daemon.socket avahi-daemon.service
CIS_CHECK
setting 2.1.2 server review 'Ensure avahi daemon services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daemon.socket avahi-daemon.service
apt purge -y avahi-daemon

systemctl stop avahi-daemon.socket avahi-daemon.service
systemctl mask avahi-daemon.socket avahi-daemon.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
cis_pkg absent kea
cis_svc stopped kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
cis_svc masked kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
CIS_CHECK
setting 2.1.3 all review 'Ensure dhcp server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
apt remove -y kea

systemctl stop kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
systemctl mask kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped named.service
cis_pkg absent bind9
cis_svc stopped named.service
cis_svc masked named.service
CIS_CHECK
setting 2.1.4 all review 'Ensure dns server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop named.service
apt purge -y bind9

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
setting 2.1.5 all review 'Ensure dnsmasq services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dnsmasq.service
apt purge -y dnsmasq

systemctl stop dnsmasq.service
systemctl mask dnsmasq.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped vsftpd.service
cis_pkg absent vsftpd
cis_svc stopped vsftpd.service
cis_svc masked vsftpd.service
CIS_CHECK
setting 2.1.6 all review 'Ensure ftp server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop vsftpd.service
apt purge -y vsftpd

systemctl stop vsftpd.service
systemctl mask vsftpd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped slapd.service
cis_pkg absent slapd
cis_svc stopped slapd.service
cis_svc masked slapd.service
CIS_CHECK
setting 2.1.7 all review 'Ensure ldap server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop slapd.service
apt purge -y slapd

systemctl stop slapd.service
systemctl mask slapd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped dovecot.socket dovecot.service
cis_pkg absent dovecot-imapd dovecot-pop3d
cis_svc stopped dovecot.socket dovecot.service
cis_svc masked dovecot.socket dovecot.service
CIS_CHECK
setting 2.1.8 all review 'Ensure message access server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dovecot.socket dovecot.service
apt purge -y dovecot-imapd dovecot-pop3d

systemctl stop dovecot.socket dovecot.service
systemctl mask dovecot.socket dovecot.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped nfs-server.service
cis_pkg absent nfs-kernel-server
cis_svc stopped nfs-server.service
cis_svc masked nfs-server.service
CIS_CHECK
setting 2.1.9 all review 'Ensure network file system services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop nfs-server.service
apt purge -y nfs-kernel-server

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
setting 2.1.10 all review 'Ensure nis server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop ypserv.service
apt purge -y ypserv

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
setting 2.1.11 server review 'Ensure print server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop cups.socket cups.service
apt purge -y cups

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
setting 2.1.12 all review 'Ensure rpcbind services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop rpcbind.socket rpcbind.service
apt purge -y rpcbind

systemctl stop rpcbind.socket rpcbind.service
systemctl mask rpcbind.socket rpcbind.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped rsync.service
cis_pkg absent rsync
cis_svc stopped rsync.service
cis_svc masked rsync.service
CIS_CHECK
setting 2.1.13 all review 'Ensure rsync services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop rsync.service
apt purge -y rsync

systemctl stop rsync.service
systemctl mask rsync.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped smbd.service
cis_pkg absent samba
cis_svc stopped smbd.service
cis_svc masked smbd.service
CIS_CHECK
setting 2.1.14 all review 'Ensure samba file server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop smbd.service
apt purge -y samba

systemctl stop smbd.service
systemctl mask smbd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped snmpd.service
cis_pkg absent snmpd
cis_svc stopped snmpd.service
cis_svc masked snmpd.service
CIS_CHECK
setting 2.1.15 all review 'Ensure snmp services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop snmpd.service
apt purge -y snmpd

systemctl stop snmpd.service
systemctl mask snmpd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped inetutils-inetd.service
cis_pkg absent telnetd
cis_svc stopped inetutils-inetd.service
cis_svc masked inetutils-inetd.service
CIS_CHECK
setting 2.1.16 all review 'Ensure telnet server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop inetutils-inetd.service
apt purge -y telnetd

systemctl stop inetutils-inetd.service
systemctl mask inetutils-inetd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped tftpd-hpa.service
cis_pkg absent tftpd-hpa
cis_svc stopped tftpd-hpa.service
cis_svc masked tftpd-hpa.service
CIS_CHECK
setting 2.1.17 all review 'Ensure tftp server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop tftpd-hpa.service
apt purge -y tftpd-hpa

systemctl stop tftpd-hpa.service
systemctl mask tftpd-hpa.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped squid.service
cis_pkg absent squid
cis_svc stopped squid.service
cis_svc masked squid.service
CIS_CHECK
setting 2.1.18 all review 'Ensure web proxy server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop squid.service
apt purge -y squid

systemctl stop squid.service
systemctl mask squid.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped apache2.socket apache2.service
cis_pkg absent apache2
cis_svc stopped nginx.service
cis_pkg absent nginx
cis_svc stopped apache2.socket apache2.service
cis_svc masked apache2.socket apache2.service
cis_svc stopped nginx.service
cis_svc masked nginx.service
CIS_CHECK
setting 2.1.19 all review 'Ensure web server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop apache2.socket apache2.service
apt purge -y apache2

systemctl stop nginx.service
apt purge -y nginx

systemctl stop apache2.socket apache2.service
systemctl mask apache2.socket apache2.service

systemctl stop nginx.service
systemctl mask nginx.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped xinetd.service
cis_pkg absent xinetd
cis_svc stopped xinetd.service
cis_svc masked xinetd.service
CIS_CHECK
setting 2.1.20 all review 'Ensure xinetd services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop xinetd.service
apt purge -y xinetd

systemctl stop xinetd.service
systemctl mask xinetd.service
:
CIS_COMMANDS

setting 2.1.22 all review 'Ensure mail transfer agents are configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

setting 2.1.23 all review 'Ensure only approved services are listening on a network interface (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop <service_name>.socket <service_name>.service
apt purge -y <package_name>

systemctl stop <service_name>.socket <service_name>.service
systemctl mask <service_name>.socket <service_name>.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nis
CIS_CHECK
setting 2.2.1 all review 'Ensure nis client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y nis
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsh-client
CIS_CHECK
setting 2.2.2 all review 'Ensure rsh client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y rsh-client
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent talk
CIS_CHECK
setting 2.2.3 all review 'Ensure talk client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y talk
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent telnet inetutils-telnet telnet-ssl
CIS_CHECK
setting 2.2.4 all review 'Ensure telnet client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y telnet inetutils-telnet telnet-ssl
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ldap-utils
CIS_CHECK
setting 2.2.5 all review 'Ensure ldap client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y ldap-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ftp tnftp atftp inetutils-ftp ftp-ssl
CIS_CHECK
setting 2.2.6 all review 'Ensure ftp client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y ftp tnftp atftp inetutils-ftp ftp-ssl
:
CIS_COMMANDS

setting 2.3.1.1 all review 'Ensure a single time synchronization daemon is in use (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt install -y chrony

systemctl stop systemd-timesyncd.service
systemctl mask systemd-timesyncd.service

apt purge -y chrony
apt autoremove chrony
:
CIS_COMMANDS

setting 2.3.2.1 all review 'Ensure systemd-timesyncd configured with authorized timeserver (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_settings=("NTP=time.nist.gov" "FallbackNTP=time-a-g.nist.gov time-b-g.nist.gov time-c-g.nist.gov")
   [ ! -d /etc/systemd/timesyncd.conf.d/ ] && mkdir /etc/systemd/timesyncd.conf.d/
   if grep -Psq -- '^\h*\[Time\]' /etc/systemd/timesyncd.conf.d/60-timesyncd.conf; then
      cis_add_lines /etc/systemd/timesyncd.conf.d/60-timesyncd.conf "${a_settings[@]}"
   else
      cis_add_lines /etc/systemd/timesyncd.conf.d/60-timesyncd.conf "[Time]" "${a_settings[@]}"
   fi
}

systemctl reload-or-restart systemd-timesyncd
CIS_COMMANDS

setting 2.3.2.2 all review 'Ensure systemd-timesyncd is enabled and running (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl unmask systemd-timesyncd.service

systemctl --now enable systemd-timesyncd.service

systemctl --now mask systemd-timesyncd.service
:
CIS_COMMANDS

setting 2.3.3.1 all review 'Ensure chrony is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d "/etc/chrony/sources.d/" ] && mkdir /etc/chrony/sources.d/
   cis_add_lines /etc/chrony/sources.d/60-sources.sources "#The maxsources option is unique to the pool directive" "pool time.nist.gov iburst maxsources 4"
   chronyc reload sources &>/dev/null
}

#!/usr/bin/env bash
{
   [ ! -d "/etc/chrony/sources.d/" ] && mkdir /etc/chrony/sources.d/
   cis_add_lines /etc/chrony/sources.d/60-sources.sources "server time-a-g.nist.gov iburst" "server 132.163.97.3 iburst" "server time-d-b.nist.gov iburst"
   chronyc reload sources &>/dev/null
}

systemctl reload-or-restart chronyd
CIS_COMMANDS

setting 2.3.3.2 all review 'Ensure chrony is running as user _chrony (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge -y chrony
apt autoremove chrony
:
CIS_COMMANDS

setting 2.3.3.3 all review 'Ensure chrony is enabled and running (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl unmask chrony.service

systemctl --now enable chrony.service

apt purge -y chrony
apt autoremove chrony
:
CIS_COMMANDS

setting 2.4.1.1 all review 'Ensure cron daemon is enabled and active (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl unmask "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
systemctl --now enable "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/crontab
cis_mode og-rwx /etc/crontab
CIS_CHECK
setting 2.4.1.2 all review 'Ensure access to /etc/crontab is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.hourly/
cis_mode og-rwx /etc/cron.hourly/
CIS_CHECK
setting 2.4.1.3 all review 'Ensure access to /etc/cron.hourly is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.daily/
cis_mode og-rwx /etc/cron.daily/
CIS_CHECK
setting 2.4.1.4 all review 'Ensure access to /etc/cron.daily is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily/
chmod og-rwx /etc/cron.daily/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.weekly/
cis_mode og-rwx /etc/cron.weekly/
CIS_CHECK
setting 2.4.1.5 all review 'Ensure access to /etc/cron.weekly is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.monthly/
cis_mode og-rwx /etc/cron.monthly/
CIS_CHECK
setting 2.4.1.6 all review 'Ensure access to /etc/cron.monthly is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly/
chmod og-rwx /etc/cron.monthly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.yearly/
cis_mode og-rwx /etc/cron.yearly/
CIS_CHECK
setting 2.4.1.7 all review 'Ensure access to /etc/cron.yearly is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.yearly/
chmod og-rwx /etc/cron.yearly/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/cron.d/
cis_mode og-rwx /etc/cron.d/
CIS_CHECK
setting 2.4.1.8 all review 'Ensure access to /etc/cron.d is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d/
chmod og-rwx /etc/cron.d/
:
CIS_COMMANDS

setting 2.4.1.9 all review 'Ensure access to crontab is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
   chmod u-x,g-wx,o-rwx /etc/cron.allow
   if grep -Pq -- '^\h*crontab\:' /etc/group; then
      chown root:crontab /etc/cron.allow
   else
      chown root:root /etc/cron.allow
   fi
}

#!/usr/bin/env bash
{
   if [ -e "/etc/cron.deny" ]; then
      chmod u-x,g-wx,o-rwx /etc/cron.deny
      if grep -Pq -- '^\h*crontab\:' /etc/group; then
         chown root:crontab /etc/cron.deny
      else
         chown root:root /etc/cron.deny
      fi
   fi
}
CIS_COMMANDS

setting 2.4.2.1 all review 'Ensure access to at is configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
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

setting 3.1.2 server review 'Ensure wireless interfaces are not available (Automated)' 'the next step depends on what the command shows; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
find /lib/modules/`uname -r`/kernel/drivers/net/wireless -name '*.ko' -printf 'install %f /bin/false\nblacklist %f\n\n' | sed 's/\.ko//1' >> /etc/modprobe.d/blacklist-wireless.conf

modprobe --showconfig | grep -E '(install|blacklist).*80211|wifi|wireless' || true
lsmod | grep -E '80211|wifi|wireless' || true
:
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
apt purge -y bluez

systemctl stop bluetooth.service
systemctl mask bluetooth.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-atm.conf "install atm /bin/false"
cis_has_lines /etc/modprobe.d/60-atm.conf "blacklist atm"
CIS_CHECK
setting 3.2.1 all ready 'Ensure atm kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r atm 2>/dev/null || true
rmmod can 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-atm.conf "install atm /bin/false"

cis_add_lines /etc/modprobe.d/60-atm.conf "blacklist atm"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-can.conf "install can /bin/false"
cis_has_lines /etc/modprobe.d/60-can.conf "blacklist can"
CIS_CHECK
setting 3.2.2 all ready 'Ensure can kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r can 2>/dev/null || true
rmmod can 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-can.conf "install can /bin/false"

cis_add_lines /etc/modprobe.d/60-can.conf "blacklist can"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-dccp.conf "install dccp /bin/false"
cis_has_lines /etc/modprobe.d/60-dccp.conf "blacklist dccp"
CIS_CHECK
setting 3.2.3 all ready 'Ensure dccp kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r dccp 2>/dev/null || true
rmmod dccp 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-dccp.conf "install dccp /bin/false"

cis_add_lines /etc/modprobe.d/60-dccp.conf "blacklist dccp"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-rds.conf "install rds /bin/false"
cis_has_lines /etc/modprobe.d/60-rds.conf "blacklist rds"
CIS_CHECK
setting 3.2.4 all ready 'Ensure rds kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r rds 2>/dev/null || true
rmmod rds 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-rds.conf "install rds /bin/false"

cis_add_lines /etc/modprobe.d/60-rds.conf "blacklist rds"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-sctp.conf "install sctp /bin/false"
cis_has_lines /etc/modprobe.d/60-sctp.conf "blacklist sctp"
CIS_CHECK
setting 3.2.5 all ready 'Ensure sctp kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r sctp 2>/dev/null || true
rmmod sctp 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-sctp.conf "install sctp /bin/false"

cis_add_lines /etc/modprobe.d/60-sctp.conf "blacklist sctp"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/modprobe.d/60-tipc.conf "install tipc /bin/false"
cis_has_lines /etc/modprobe.d/60-tipc.conf "blacklist tipc"
CIS_CHECK
setting 3.2.6 all ready 'Ensure tipc kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r tipc 2>/dev/null || true
rmmod tipc 2>/dev/null || true

cis_add_lines /etc/modprobe.d/60-tipc.conf "install tipc /bin/false"

cis_add_lines /etc/modprobe.d/60-tipc.conf "blacklist tipc"
:
CIS_COMMANDS

setting 3.2.7 all review 'Ensure unneeded network protocol kernel modules are not available (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find /lib/modules/"$(uname -r)"/kernel/net -type f -name '*.ko*' -printf '%f\n' | sed -E 's/\.ko(\.[xg]z|\.zst)?$//' | sort -u

cat > /etc/modprobe.d/60-cis-network-disabled.conf << 'EOF'
CIS 3.2.7 -- site-maintained network-protocol module deny list
# Each entry must be reviewed against the site's required-protocol inventory. install esp4 /bin/false
blacklist esp4
install esp6 /bin/false
blacklist esp6
install rxrpc /bin/false
blacklist rxrpc
# Add additional unneeded network-protocol modules here.
EOF

for m in esp4 esp6 rxrpc; do modprobe -r "$m" 2>/dev/null; rmmod "$m"
2>/dev/null; done

update-initramfs -u
:
CIS_COMMANDS

setting 3.3.1.1 all review 'Ensure net.ipv4.ip_forward is configured (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.ip_forward" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.ip_forward = 0"

sysctl --system
CIS_COMMANDS

setting 3.3.1.2 all review 'Ensure net.ipv4.conf.all.forwarding is configured (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.forwarding = 0"

sysctl --system
CIS_COMMANDS

setting 3.3.1.3 all review 'Ensure net.ipv4.conf.default.forwarding is configured (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.forwarding = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.send_redirects 0
CIS_CHECK
setting 3.3.1.4 all ready 'Ensure net.ipv4.conf.all.send_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.send_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.send_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.send_redirects 0
CIS_CHECK
setting 3.3.1.5 all ready 'Ensure net.ipv4.conf.default.send_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.send_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.send_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.icmp_ignore_bogus_error_responses 1
CIS_CHECK
setting 3.3.1.6 all ready 'Ensure net.ipv4.icmp_ignore_bogus_error_responses is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.icmp_ignore_bogus_error_responses" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.icmp_ignore_bogus_error_responses = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.icmp_echo_ignore_broadcasts 1
CIS_CHECK
setting 3.3.1.7 all ready 'Ensure net.ipv4.icmp_echo_ignore_broadcasts is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.icmp_echo_ignore_broadcasts" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.icmp_echo_ignore_broadcasts = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.accept_redirects 0
CIS_CHECK
setting 3.3.1.8 all ready 'Ensure net.ipv4.conf.all.accept_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.accept_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.accept_redirects 0
CIS_CHECK
setting 3.3.1.9 all ready 'Ensure net.ipv4.conf.default.accept_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.accept_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.secure_redirects 0
CIS_CHECK
setting 3.3.1.10 all ready 'Ensure net.ipv4.conf.all.secure_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.secure_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.secure_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.secure_redirects 0
CIS_CHECK
setting 3.3.1.11 all ready 'Ensure net.ipv4.conf.default.secure_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.secure_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.secure_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.rp_filter 1
CIS_CHECK
setting 3.3.1.12 all ready 'Ensure net.ipv4.conf.all.rp_filter is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.rp_filter" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.rp_filter = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.rp_filter 1
CIS_CHECK
setting 3.3.1.13 all ready 'Ensure net.ipv4.conf.default.rp_filter is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.rp_filter" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.rp_filter = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.accept_source_route 0
CIS_CHECK
setting 3.3.1.14 all ready 'Ensure net.ipv4.conf.all.accept_source_route is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.accept_source_route = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.accept_source_route 0
CIS_CHECK
setting 3.3.1.15 all ready 'Ensure net.ipv4.conf.default.accept_source_route is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.accept_source_route = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.log_martians 1
CIS_CHECK
setting 3.3.1.16 all ready 'Ensure net.ipv4.conf.all.log_martians is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.log_martians" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.log_martians = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.log_martians 1
CIS_CHECK
setting 3.3.1.17 all ready 'Ensure net.ipv4.conf.default.log_martians is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.log_martians" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.default.log_martians = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.tcp_syncookies 1
CIS_CHECK
setting 3.3.1.18 all ready 'Ensure net.ipv4.tcp_syncookies is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.tcp_syncookies" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.tcp_syncookies = 1"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.route_localnet 0
CIS_CHECK
setting 3.3.1.19 all ready 'Ensure net.ipv4.conf.all.route_localnet is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.route_localnet" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv4_sysctl.conf "net.ipv4.conf.all.route_localnet = 0"

sysctl --system
CIS_COMMANDS

setting 3.3.2.1 all review 'Ensure net.ipv6.conf.all.forwarding is configured (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.all.forwarding = 0"

sysctl --system
CIS_COMMANDS

setting 3.3.2.2 all review 'Ensure net.ipv6.conf.default.forwarding is configured (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.default.forwarding = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
[ ! -d /proc/sys/net/ipv6 ] || cis_sysctl net.ipv6.conf.all.accept_redirects 0
CIS_CHECK
setting 3.3.2.3 all ready 'Ensure net.ipv6.conf.all.accept_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.all.accept_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
[ ! -d /proc/sys/net/ipv6 ] || cis_sysctl net.ipv6.conf.default.accept_redirects 0
CIS_CHECK
setting 3.3.2.4 all ready 'Ensure net.ipv6.conf.default.accept_redirects is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.default.accept_redirects = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
[ ! -d /proc/sys/net/ipv6 ] || cis_sysctl net.ipv6.conf.all.accept_source_route 0
CIS_CHECK
setting 3.3.2.5 all ready 'Ensure net.ipv6.conf.all.accept_source_route is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.all.accept_source_route = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
[ ! -d /proc/sys/net/ipv6 ] || cis_sysctl net.ipv6.conf.default.accept_source_route 0
CIS_CHECK
setting 3.3.2.6 all ready 'Ensure net.ipv6.conf.default.accept_source_route is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.default.accept_source_route = 0"

sysctl --system
CIS_COMMANDS

setting 3.3.2.7 all review 'Ensure net.ipv6.conf.all.accept_ra is configured (Automated)' 'computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_ra" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.all.accept_ra = 0"

sysctl --system
CIS_COMMANDS

setting 3.3.2.8 all review 'Ensure net.ipv6.conf.default.accept_ra is configured (Automated)' 'computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_ra" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
cis_add_lines /etc/sysctl.d/60-ipv6_sysctl.conf "net.ipv6.conf.default.accept_ra = 0"

sysctl --system
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present ufw
CIS_CHECK
setting 4.1.1 all ready 'Ensure ufw is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y ufw
:
CIS_COMMANDS

setting 4.1.2 all review 'Ensure ufw service is configured (Automated)' 'part of it is file content or output, not a command; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask ufw.service

systemctl --now enable ufw.service
active

ufw enable
:
CIS_COMMANDS

setting 4.1.3 all review 'Ensure ufw incoming default is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw default deny incoming
:
CIS_COMMANDS

setting 4.1.5 all review 'Ensure ufw routed default is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw default deny routed
:
CIS_COMMANDS

setting 5.1.1 all review 'Ensure access to /etc/ssh/sshd_config is configured (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   chmod u-x,og-rwx /etc/ssh/sshd_config
   chown root:root /etc/ssh/sshd_config
   while IFS= read -r -d $'\0' l_file; do
      if [ -e "$l_file" ]; then
         chmod u-x,og-rwx "$l_file"
         chown root:root "$l_file"
      fi
   done < <(find /etc/ssh/sshd_config.d -type f -print0 2>/dev/null)
}
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root root /etc/ssh/sshd_config.d/
cis_mode 0700 /etc/ssh/sshd_config.d/
CIS_CHECK
setting 5.1.2 all ready 'Ensure access to /etc/ssh/sshd_config.d/ directory is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config.d/
chmod 0700 /etc/ssh/sshd_config.d/
:
CIS_COMMANDS

setting 5.1.3 all review 'Ensure access to SSH private host key files is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:root "$l_file"
         chmod 0600 "$l_file"
      fi
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
CIS_COMMANDS

setting 5.1.4 all review 'Ensure access to SSH public host key files is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:root "$l_file"
         chmod 0644 "$l_file"
      fi
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
CIS_COMMANDS

setting 5.1.5 all review 'Ensure sshd access is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.6 all review 'Ensure sshd Banner is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"

systemctl reload sshd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/ssh/sshd_config.d/10-cis-sshd.conf 'Ciphers -3des-cbc,blowfish-cbc,cast128-cbc,aes128-cbc,aes192-cbc,aes256-cbc,arcfour,arcfour128,arcfour256,rijndael-cbc@lysator.liu.se'
CIS_CHECK
setting 5.1.7 all review 'Ensure sshd Ciphers are configured (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/ssh/sshd_config.d/10-cis-sshd.conf 'Ciphers -3des-cbc,blowfish-cbc,cast128-cbc,aes128-cbc,aes192-cbc,aes256-cbc,arcfour,arcfour128,arcfour256,rijndael-cbc@lysator.liu.se'

systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.8 all review 'Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.9 all review 'Ensure sshd DisableForwarding is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.10 all review 'Ensure sshd GSSAPIAuthentication is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.11 all review 'Ensure sshd HostbasedAuthentication is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.12 all review 'Ensure sshd IgnoreRhosts is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.13 all review 'Ensure sshd KexAlgorithms is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.14 all review 'Ensure sshd post-quantum cryptography key exchange algorithms are configured (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf '%s\n' 'KexAlgorithms +sntrup761x25519-sha512,mlkem768x25519-sha256' > /etc/ssh/sshd_config.d/10-cis-sshd.conf

printf '%s\n' 'KexAlgorithms +sntrup761x25519-sha512' > /etc/ssh/sshd_config.d/10-cis-sshd.conf

systemctl reload-or-restart sshd.service

sshd -T | grep -i '^kexalgorithms'

systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.15 all review 'Ensure sshd LoginGraceTime is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.16 all review 'Ensure sshd LogLevel is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.17 all review 'Ensure sshd MACs are configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.18 all review 'Ensure sshd MaxAuthTries is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.19 all review 'Ensure sshd MaxSessions is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.20 all review 'Ensure sshd MaxStartups is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.21 all review 'Ensure sshd PermitEmptyPasswords is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.22 all review 'Ensure sshd PermitRootLogin is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.23 all review 'Ensure sshd PermitUserEnvironment is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

setting 5.1.24 all review 'Ensure sshd UsePAM is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload sshd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo-rs
cis_pkg present sudo
cis_pkg present libsss-sudo sssd
CIS_CHECK
setting 5.2.1 all review 'Ensure sudo is installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt install -y sudo-rs

apt install -y sudo

apt install -y libsss-sudo sssd
:
CIS_COMMANDS

setting 5.2.3 all review 'Ensure sudo log file exists (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' '# CIS 5.2.3 -- durable sudo event capture' \
  'authpriv.*    /var/log/sudo.log' \
  > /etc/rsyslog.d/30-sudo.conf
systemctl restart rsyslog

touch /var/log/sudo.log
chmod 0640 /var/log/sudo.log
chown root:adm /var/log/sudo.log
:
CIS_COMMANDS

setting 5.2.7 all review 'Ensure access to the su command is restricted (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpam-runtime
CIS_CHECK
setting 5.3.1.1 all ready 'Ensure latest version of pam is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y libpam-runtime
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpam-modules
CIS_CHECK
setting 5.3.1.2 all ready 'Ensure latest version of libpam-modules is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y libpam-modules
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libpam-pwquality
CIS_CHECK
setting 5.3.1.3 all ready 'Ensure latest version of libpam-pwquality is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y libpam-pwquality
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present cracklib-runtime
CIS_CHECK
setting 5.3.1.4 all ready 'Ensure latest version of cracklib-runtime is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y cracklib-runtime
:
CIS_COMMANDS

setting 5.3.2.1 all review 'Ensure pam_unix module is enabled (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pam-auth-update --enable unix
:
CIS_COMMANDS

setting 5.3.2.2 all review 'Ensure pam_faillock module is enabled (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   arr=('Name: Enable pam_faillock to deny access' 'Default: yes' 'Priority: 0' 'Auth-Type: Primary' 'Auth:' '        [default=die]
pam_faillock.so authfail')
   printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock
}

#!/usr/bin/env bash
{
   arr=('Name: Notify of failed login attempts and reset count upon success' 'Default: yes' 'Priority: 1024' 'Auth-Type: Primary' 'Auth:' '
requisite                       pam_faillock.so preauth' 'Account-Type: Primary' 'Account:' '        required
pam_faillock.so')
   printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock_notify
}

pam-auth-update --enable <profile_filename>

pam-auth-update --enable faillock
pam-auth-update --enable faillock_notify
CIS_COMMANDS

setting 5.3.2.3 all review 'Ensure pam_pwquality module is enabled (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -P -- '\bpam_pwquality\.so\b' /usr/share/pam-configs/* || true

pam-auth-update --enable {PROFILE_NAME}

pam-auth-update --enable pwquality

#!/usr/bin/env bash
{
 arr=('Name: Pwquality password strength checking' 'Default: yes' 'Priority: 1024' 'Conflicts: cracklib' 'Password-Type: Primary' 'Password:' ' requisite pam_pwquality.so retry=3')
 printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/pwquality
}

pam-auth-update --enable pwquality
:
CIS_COMMANDS

setting 5.3.2.4 all review 'Ensure pam_pwhistory module is enabled (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -P -- '\bpam_pwhistory\.so\b' /usr/share/pam-configs/* || true

pam-auth-update --enable {PROFILE_NAME}

pam-auth-update --enable pwhistory

#!/usr/bin/env bash
{
 arr=('Name: pwhistory password history checking' 'Default: yes' 'Priority: 1024' 'Password-Type: Primary' 'Password:' ' requisite pam_pwhistory.so remember=24 enforce_for_root use_authtok')
 printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/pwhistory
}

pam-auth-update --enable pwhistory

grep -P '^\s*password\s+' /etc/pam.d/common-password | grep pam_pwhistory || true

sed -i '/pam_pwhistory/d' /etc/pam.d/common-password
pam-auth-update --enable pwhistory
:
CIS_COMMANDS

setting 5.3.3.1.1 all review 'Ensure password failed attempts lockout is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
grep -Pl -- '\bpam_faillock\.so\h+([^#\n\r]+\h+)?deny\b' /usr/share/pam-configs/* || true
:
CIS_COMMANDS

setting 5.3.3.1.2 all review 'Ensure password unlock time is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
grep -Pl -- '\bpam_faillock\.so\h+([^#\n\r]+\h+)?unlock_time\b' /usr/share/pam-configs/* || true
:
CIS_COMMANDS

setting 5.3.3.2.1 all review 'Ensure password number of changed characters is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "difok = 2" > /etc/security/pwquality.conf.d/50-pwdifok.conf
}

grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?difok\b' /usr/share/pam-configs/*
CIS_COMMANDS

setting 5.3.3.2.2 all review 'Ensure password length is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   sed -ri 's/^\s*minlen\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "minlen = 14" > /etc/security/pwquality.conf.d/50-pwlength.conf
}

grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?minlen\b' /usr/share/pam-configs/*
CIS_COMMANDS

setting 5.3.3.2.3 all review 'Ensure password complexity is configured (Manual)' 'CIS marks it as Manual; a long script had wrapped lines' <<'CIS_COMMANDS'
set -e
grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?(minclass|[dulo]credit)\b' /usr/share/pam-configs/* || true

#!/usr/bin/env bash
{
   sed -ri 's/^\s*minclass\s*=/# &/' /etc/security/pwquality.conf
   sed -ri 's/^\s*[dulo]credit\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "minclass = 3" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
}

#!/usr/bin/env bash
{
   sed -ri 's/^\s*minclass\s*=/# &/' /etc/security/pwquality.conf
   sed -ri 's/^\s*[dulo]credit\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '%s\n' "dcredit = -1" "ucredit = -1" "lcredit = -1" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
}
:
CIS_COMMANDS

setting 5.3.3.2.4 all review 'Ensure password same consecutive characters is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
 sed -ri 's/^\s*maxrepeat\s*=/# &/' /etc/security/pwquality.conf
 [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
 printf '\n%s' "maxrepeat = 3" > /etc/security/pwquality.conf.d/50-pwrepeat.conf
}

grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?maxrepeat\b' /usr/share/pam-configs/*
CIS_COMMANDS

setting 5.3.3.2.5 all review 'Ensure password maximum sequential characters is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   sed -ri 's/^\s*maxsequence\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "maxsequence = 3" > /etc/security/pwquality.conf.d/50-pwmaxsequence.conf
}

grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?maxsequence\b' /usr/share/pam-configs/*
CIS_COMMANDS

setting 5.3.3.2.6 all review 'Ensure password dictionary check is enabled (Automated)' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri 's/^\s*dictcheck\s*=/# &/' /etc/security/pwquality.conf /etc/security/pwquality.conf.d/*.conf 2>/dev/null || true

grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?dictcheck\b' /usr/share/pam-configs/* || true
:
CIS_COMMANDS

setting 5.3.3.2.7 all review 'Ensure password quality checking is enforced (Automated)' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?enforcing=0\b' /usr/share/pam-configs/* || true

sed -ri 's/^\s*enforcing\s*=\s*0/# &/' /etc/security/pwquality.conf /etc/security/pwquality.conf.d/*.conf
:
CIS_COMMANDS

setting 5.3.3.2.8 all review 'Ensure password quality is enforced for the root user (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s\n' "enforce_for_root" > /etc/security/pwquality.conf.d/50-pwroot.conf
}
CIS_COMMANDS

setting 5.3.3.3.1 all review 'Ensure password history remember is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -RPl '\bpam_pwhistory\.so\b' /usr/share/pam-configs/ || true

pam-auth-update --enable <profile-name>

grep -Pi -- '^\h*remember\h*=\h*\d+\b' /etc/security/pwhistory.conf || true
grep -PHs -- '\bpam_pwhistory\.so\b[^#\n\r]*\bremember=' /etc/pam.d/common-password || true
:
CIS_COMMANDS

setting 5.3.3.3.2 all review 'Ensure password history is enforced for the root user (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
profiles=$(grep -Rl "pam_pwhistory.so" /usr/share/pam-configs/ || true)
for profile in $profiles; do
 if grep -Pq '\h+pam_pwhistory\.so\h+([^#\n\r]+\h+)?enforce_for_root\b' "$profile"; then
 sed -Ei '/pam_pwhistory\.so/s/\benforce_for_root\b//g' "$profile"
 sed -Ei 's/[[:space:]]+/ /g' "$profile"
 echo "Updated pam profile: $profile"
 pam-auth-update --package < /dev/null
 fi
done
}

grep -Pi -- '^\h*enforce_for_root\b' /etc/security/pwhistory.conf
grep -P -- '\bpam_pwhistory\.so\b' /etc/pam.d/common-password
CIS_COMMANDS

setting 5.3.3.3.3 all review 'Ensure pam_pwhistory includes use_authtok (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
profiles=$(grep -Rl "pam_pwhistory.so" /usr/share/pam-configs/ || true)
for profile in $profiles; do
 if grep -Pq '\h+pam_pwhistory\.so\h+([^#\n\r]+\h+)?use_authtok\b' "$profile"; then
 sed -Ei '/pam_pwhistory\.so/s/\buse_authtok\b//g' "$profile"
 sed -Ei 's/[[:space:]]+/ /g' "$profile"
 echo "Updated pam profile: $profile"
 pam-auth-update --package < /dev/null
 fi
done
}

grep -Pi -- '^\h*use_authtok\b' /etc/security/pwhistory.conf
grep -P -- '\bpam_pwhistory\.so\b' /etc/pam.d/common-password
CIS_COMMANDS

setting 5.3.3.4.1 all review 'Ensure pam_unix does not include nullok (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -PH -- '^\h*([^#\n\r]+\h+)?pam_unix\.so\h+([^#\n\r]+\h+)?nullok\b' /usr/share/pam-configs/* || true

pam-auth-update --enable <EDITED_PROFILE_NAME>

pam-auth-update --enable unix
:
CIS_COMMANDS

setting 5.3.3.4.2 all review 'Ensure pam_unix does not include remember (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -PH -- '^\h*([^#\n\r]+\h+)?pam_unix\.so\h+([^#\n\r]+\h+)?remember\b' /usr/share/pam-configs/* || true

pam-auth-update --enable <EDITED_PROFILE_NAME>

pam-auth-update --enable unix
:
CIS_COMMANDS

setting 5.3.3.4.3 all review 'Ensure pam_unix includes a strong password hashing algorithm (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/Password-Type:/{ f = 1;next } /-Type:/{ f = 0 } f {if (/pam_unix\.so/) print FILENAME}' /usr/share/pam-configs/*

pam-auth-update --enable <MODIFIED_PROFILE_NAME>

pam-auth-update --enable unix
:
CIS_COMMANDS

setting 5.3.3.4.4 all review 'Ensure pam_unix includes use_authtok (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/Password-Type:/{ f = 1;next } /-Type:/{ f = 0 } f {if (/pam_unix\.so/) print FILENAME}' /usr/share/pam-configs/*

pam-auth-update --enable <MODIFIED_PROFILE_NAME>

pam-auth-update --enable unix
:
CIS_COMMANDS

setting 5.4.1.1 all review 'Ensure password expiration is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($5 > 365 || $5 < 1)system ("chage --maxdays 365 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.4.1.3 all review 'Ensure password expiration warning days is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($6 < 7)system ("chage --warndays 7 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.4.1.5 all review 'Ensure inactive password lock is configured (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f <N>

useradd -D -f 45

chage --inactive <N> <user>

awk -F: '($2~/^\$.+\$/) {if($7 > 45 || $7 < 0)system ("chage --inactive 45 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.4.1.6 all review 'Ensure all users last password change date is in the past (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -d "$(date +%Y-%m-%d)" <user>

chage -d 0 <user>
:
CIS_COMMANDS

setting 5.4.2.1 all review 'Ensure root is the only UID 0 account (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -u 0 root
:
CIS_COMMANDS

setting 5.4.2.2 all review 'Ensure root is the only GID 0 account (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root

groupmod -g 0 root
:
CIS_COMMANDS

setting 5.4.2.3 all ready 'Ensure group root is the only GID 0 group (Automated)' '' <<'CIS_COMMANDS'
set -e
groupmod -g 0 root
:
CIS_COMMANDS

setting 5.4.2.4 all review 'Ensure root account access is controlled (Automated)' 'it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd root

usermod -L root
:
CIS_COMMANDS

setting 5.4.2.7 all review 'Ensure system accounts do not have a valid login shell (Automated)' 'a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(command -v nologin) <user>

#!/usr/bin/env bash
{
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   awk -v pat="$l_valid_shells" -F: '($1!~/^(root|halt|sync|shutdown|nfsnobody)$/ && ($3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' || $3 == 65534) && $(NF) ~ pat) {system ("usermod -s '"$(command -v nologin)"' " $1)}' /etc/passwd
}
:
CIS_COMMANDS

setting 5.4.2.8 all review 'Ensure accounts without a valid login shell are locked (Automated)' 'a long script had wrapped lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -L <user>

#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   while IFS= read -r l_user; do
      passwd -S "$l_user" | awk '$2 !~ /^L/ {system ("usermod -L " $1)}'
   done < <(awk -v pat="$l_valid_shells" -F: '($1 != "root" && $(NF) !~ pat) {print $1}' /etc/passwd)
}
:
CIS_COMMANDS

setting 5.4.3.2 all review 'Ensure default user shell timeout is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "# Set TMOUT to 900 seconds" "typeset -xr TMOUT=900" > /etc/profile.d/50-tmout.sh
:
CIS_COMMANDS

setting 5.4.3.3 all review 'Ensure default user umask is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   while IFS= read -r -d $'\0' l_file; do
      sed -ri '/^\s*umask\s+0?(0[01][0-7]|0[0-7][^7]|[^0][0-7][0-7])(\s*|\s+.*)$/s/^/# /' "$l_file"
   done < <(find /etc/profile.d/ -type f -name '*.sh' -print0)
}

cis_add_lines /etc/profile.d/60-default_umask.sh "umask 027"
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked systemd-journald.service
cis_svc enabled systemd-journald.service
cis_svc running systemd-journald.service
CIS_CHECK
setting 6.1.1.1.1 all ready 'Ensure journald service is active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask systemd-journald.service
systemctl --now enable systemd-journald.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped systemd-journal-remote.socket systemd-journal-remote.service
cis_svc masked systemd-journal-remote.socket systemd-journal-remote.service
CIS_CHECK
setting 6.1.1.1.2 all ready 'Ensure systemd-journal-remote service is not in use (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
:
CIS_COMMANDS

setting 6.1.1.1.3 all review 'Ensure journald is configured to send logs to rsyslog (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
 [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
 if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
 cis_add_lines /etc/systemd/journald.conf.d/60-journald.conf "ForwardToSyslog=yes"
 else
 cis_add_lines /etc/systemd/journald.conf.d/60-journald.conf "[Journal]" "ForwardToSyslog=yes"
 fi
}

systemctl reload-or-restart systemd-journald.service
CIS_COMMANDS

setting 6.1.1.1.5 all review 'Ensure journald log file rotation is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart systemd-journald
:
CIS_COMMANDS

setting 6.1.1.1.6 all review 'Ensure journald Storage is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      cis_add_lines /etc/systemd/journald.conf.d/60-journald.conf "Storage=persistent"
   else
      cis_add_lines /etc/systemd/journald.conf.d/60-journald.conf "[Journal]" "Storage=persistent"
   fi
}

systemctl reload-or-restart systemd-journald
CIS_COMMANDS

setting 6.1.1.1.7 all review 'Ensure journald Compress is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      cis_add_lines /etc/systemd/journald.conf.d/60-journald.conf "Compress=yes"
   else
      cis_add_lines /etc/systemd/journald.conf.d/60-journald.conf "[Journal]" "Compress=yes"
   fi
}

systemctl reload-or-restart systemd-journald
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
CIS_CHECK
setting 6.1.2.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked rsyslog.service
cis_svc enabled rsyslog.service
cis_svc running rsyslog.service
CIS_CHECK
setting 6.1.2.2 all review 'Ensure rsyslog service is enabled and active (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl unmask rsyslog.service
systemctl enable rsyslog.service
systemctl start rsyslog.service
:
CIS_COMMANDS

setting 6.1.2.3 all review 'Ensure rsyslog log file creation mode is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.2.4 all review 'Ensure rsyslog logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.2.5 all review 'Ensure rsyslog is configured to send logs to a remote log host (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart rsyslog.service
:
CIS_COMMANDS

setting 6.1.2.6 all review 'Ensure rsyslog is not configured to receive logs from a remote client (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.3.1 all review 'Ensure access to all logfiles has been configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
 a_output2=()
 f_file_test_fix()
 {
 a_out2=()
 maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
 if [ $(( $l_mode & $perm_mask )) -gt 0 ]; then
 a_out2+=(" o Mode: \"$l_mode\" should be \"$maxperm\" or more restrictive" " x Removing excess permissions")
 chmod "$l_rperms" "$l_fname"
 fi
 if [[ ! "$l_user" =~ $l_auser ]]; then
 a_out2+=(" o Owned by: \"$l_user\" and should be owned by \"${l_auser//|/ or }\"" " x Changing ownership to: \"$l_fix_account\"")
 chown "$l_fix_account" "$l_fname"
 fi
 if [[ ! "$l_group" =~ $l_agroup ]]; then
 a_out2+=(" o Group owned by: \"$l_group\" and should be group owned by \"${l_agroup//|/ or }\"" " x Changing group ownership to: \"$l_fix_account\"")
 chgrp "$l_fix_account" "$l_fname"
 fi
 [ "${#a_out2[@]}" -gt 0 ] && a_output2+=(" - File: \"$l_fname\" is:" "${a_out2[@]}")
 }
 l_fix_account='root'
 while IFS= read -r -d $'\0' l_file; do
 while IFS=: read -r l_fname l_mode l_user l_group; do
 if grep -Pq -- '\/(apt)\h*$' <<< "$(dirname "$l_fname")"; then
 perm_mask='0133' l_rperms="u-x,go-wx" l_auser="root" l_agroup="(root|adm)"; f_file_test_fix
 else
 case "$(basename "$l_fname")" in
 lastlog | lastlog.* | wtmp | wtmp.* | wtmp-* | btmp | btmp.* | btmp-* | README)
 perm_mask='0113' l_rperms="ug-x,o-wx" l_auser="root" l_agroup="(root|utmp)"
 f_file_test_fix ;;
 cloud-init.log* | localmessages* | waagent.log*)
 perm_mask='0133' l_rperms="u-x,go-wx" l_auser="(root|syslog)" l_agroup="(root|adm)"
 f_file_test_fix ;;
 secure | auth.log | syslog | messages)
 perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
 f_file_test_fix ;;
 SSSD | sssd)
 perm_mask='0117' l_rperms="ug-x,o-rwx" l_auser="(root|SSSD)" l_agroup="(root|SSSD)"
 f_file_test_fix ;;
 gdm | gdm3)
 perm_mask='0117' l_rperms="ug-x,o-rwx" l_auser="root" l_agroup="(root|gdm|gdm3)"
 f_file_test_fix ;;
 *.journal | *.journal~)
 perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="root" l_agroup="(root|systemd-journal)"
 f_file_test_fix ;;
 *)
 perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
 if [ "$l_user" = "root" ] || ! grep -Pq -- "^\h*$(awk -F: '$1=="'"$l_user"'" {print $7}' /etc/passwd)\b" /etc/shells; then
 ! grep -Pq -- "$l_auser" <<< "$l_user" && l_auser="(root|syslog|$l_user)"
 ! grep -Pq -- "$l_agroup" <<< "$l_group" && l_agroup="(root|adm|$l_group)"
 fi
 f_file_test_fix ;;
 esac
 fi
 done < <(stat -Lc '%n:%#a:%U:%G' "$l_file")
 done < <(find -L /var/log -type f \( -perm /0137 -o ! -user root -o ! -group root \) -print0)
 if [ "${#a_output2[@]}" -le 0 ]; then # If all files passed, then we report no changes
 a_output+=(" - All files in \"/var/log/\" have appropriate permissions and ownership")
 printf '\n%s' "- All files in \"/var/log/\" have appropriate permissions and ownership" " o No changes required" ""
 else
 printf '\n%s' "${a_output2[@]}" ""
 fi
}
CIS_COMMANDS

setting 6.3.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install -y aide aide-common

aideinit
mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked dailyaidecheck.timer dailyaidecheck.service
cis_svc enabled dailyaidecheck.timer
cis_svc running dailyaidecheck.timer
CIS_CHECK
setting 6.3.2 all ready 'Ensure filesystem integrity is regularly checked (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask dailyaidecheck.timer dailyaidecheck.service

systemctl --now enable dailyaidecheck.timer
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/passwd
cis_owner root root /etc/passwd
CIS_CHECK
setting 7.1.1 all ready 'Ensure access to /etc/passwd is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd
chown root:root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/passwd-
cis_owner root root /etc/passwd-
CIS_CHECK
setting 7.1.2 all ready 'Ensure access to /etc/passwd- is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd-
chown root:root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/group
cis_owner root root /etc/group
CIS_CHECK
setting 7.1.3 all ready 'Ensure access to /etc/group is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group
chown root:root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/group-
cis_owner root root /etc/group-
CIS_CHECK
setting 7.1.4 all ready 'Ensure access to /etc/group- is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group-
chown root:root /etc/group-
:
CIS_COMMANDS

setting 7.1.5 all review 'Ensure access to /etc/shadow is configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/shadow
  -OR-
chown root:root /etc/shadow

chmod u-x,g-wx,o-rwx /etc/shadow
:
CIS_COMMANDS

setting 7.1.6 all review 'Ensure access to /etc/shadow- is configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/shadow-
  -OR-
chown root:root /etc/shadow-

chmod u-x,g-wx,o-rwx /etc/shadow-
:
CIS_COMMANDS

setting 7.1.7 all review 'Ensure access to /etc/gshadow is configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
grpconv

chown root:shadow /etc/gshadow
  -OR-
chown root:root /etc/gshadow

chmod u-x,g-wx,o-rwx /etc/gshadow
:
CIS_COMMANDS

setting 7.1.8 all review 'Ensure access to /etc/gshadow- is configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/gshadow-
  -OR-
chown root:root /etc/gshadow-

chmod u-x,g-wx,o-rwx /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode u-x,go-wx /etc/shells
cis_owner root root /etc/shells
CIS_CHECK
setting 7.1.9 all ready 'Ensure access to /etc/shells is configured (Automated)' '' <<'CIS_COMMANDS'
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
setting 7.1.10 all ready 'Ensure access to /etc/security/opasswd is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
[ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
[ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
[ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
:
CIS_COMMANDS

setting 7.1.11 all review 'Ensure world writable files and directories are secured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_smask='01000' a_file=() a_dir=()
   a_path=(-path "*/containers/storage/*" -o -path "*/containerd/*" -o -path "*/kubelet/*" -o -path "/sys/*" -o -path "/snap/*" -o -path "/boot/efi/*")
   l_exclude="nfs|proc|cifs|smb|vfat|iso9660|efivarfs|selinuxfs|ncpfs"
   l_exclude2="\/run|\/tmp|\/var\/tmp"
   while IFS= read -r l_mount; do
      while IFS= read -r -d $'\0' l_file; do
         l_mode="$(stat -Lc '%#a' "$l_file" 2>/dev/null)"
         if [ -f "$l_file" ]; then # Remove excess permissions from WW files
            printf '%s\n' "" " - File: \"$l_file\" is mode: \"$l_mode\"" \
            "  - removing write permission on \"$l_file\" from \"other\""
            chmod o-w "$l_file"
         fi
         if [ -d "$l_file" ]; then # Add sticky bit
            if [ ! $(( $l_mode & $l_smask )) -gt 0 ]; then
               printf '%s\n' "" " - Directory: \"$l_file\" is mode: \"$l_mode\"" \
               "    and doesn't have the sticky bit set" \
               "  - Adding the sticky bit"
               chmod a+t "$l_file"
            fi
         fi
      done < <(find "$l_mount" -mount -xdev \( "${a_path[@]}" \) \
      -prune -o \( -type f -o -type d \) -perm -0002 -print0 2> /dev/null)
   done < <(findmnt -Dkerno fstype,target | \
   awk '($1 !~ /^\s*('"$l_exclude"')/ && $2 !~ /^('"$l_exclude2"')(\/|$)/){print $2}')
}
CIS_COMMANDS

setting 7.2.1 all review 'Ensure accounts in /etc/passwd use shadowed passwords (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pwconv
:
CIS_COMMANDS

setting 7.2.2 all review 'Ensure /etc/shadow password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
:
CIS_COMMANDS

setting 7.2.4 all review 'Ensure shadow group is empty (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/(^shadow:[^:]*:[^:]*:)([^:]+$)/\1/' /etc/group

usermod -g <primary group> <user>
:
CIS_COMMANDS

setting 7.2.9 all review 'Ensure local interactive user home directories are configured (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output=() a_output2=() a_exists2=() a_mode2=() a_owner2=()
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   l_mask='0027'; l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
   l_users="$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | wc -l)"
   [ "$l_users" -gt 10000 ] && printf '%s\n' "" "  ** INFO **" \
   "  $l_users Local interactive users found on the system" "  This may be a long running process" "  **********"
   while IFS=" " read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         while IFS=: read -r l_own l_mode; do
            if [ "$l_user" != "$l_own" ]; then
               a_owner2+=("  - User: \"$l_user\" Home \"$l_home\" is owned by: \"$l_own\"" \
               "    changing owner to: \"$l_user\"") && chown "$l_user" "$l_home"
            fi
            if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
               a_mode2+=("  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\"" \
               "    changing to mode: \"$l_max\" or more restrictive")
               chmod g-w,o-rwx "$l_home"
            fi
         done <<< "$(stat -Lc '%U:%#a' "$l_home")"
      else
         a_exists2+=("  - User: \"$l_user\" Home Directory: \"$l_home\" Doesn't exist")
      fi
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   [ "${#a_exists2[@]}" -gt 0 ] && a_output2+=("${a_exists2[@]}")
   [ "${#a_mode2[@]}" -gt 0 ] && a_output2+=("${a_mode2[@]}")
   [ "${#a_owner2[@]}" -gt 0 ] && a_output2+=("${a_owner2[@]}")
   if [ "${#a_output2[@]}" -gt 0 ]; then
      printf '%s\n' "" "${a_output2[@]}"
   else
      printf '%s\n' "" "- No changes required"
   fi
}
CIS_COMMANDS

setting 7.2.10 all review 'Ensure local interactive user dot files access is configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=(); a_output3=()
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_user_and_home=() # Create array with local users and their home directories
   while read -r l_local_user l_local_user_home; do # Populate array with users and user home location
      [[ -n "$l_local_user" && -n "$l_local_user_home" ]] && a_user_and_home+=("$l_local_user:$l_local_user_home")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_user_and_home[@]}" # Here if we want to look at number of users before proceeding
   [ "${#a_user_and_home[@]}" -gt "$l_maxsize" ] && printf '%s\n' "" "  ** INFO **" \
   "  - \"$l_asize\" Local interactive users found on the system" \
   "  - This may be a long running check" ""
   file_access_fix()
   {
      a_access_out=()
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive" \
         "     Updating file: \"$l_hdfile\" to be mode: \"$l_max\" or more restrictive"
         chmod "$l_change" "$l_hdfile"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"" \
         "     Updating file: \"$l_hdfile\" to be owned by \"${l_user//|/ or }\""
         chown "$l_user" "$l_hdfile"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"" \
         "     Updating file: \"$l_hdfile\" to be group owned by \"${l_group//|/ or }\""
         chgrp "$l_group" "$l_hdfile"
      fi
   }
   while IFS=: read -r l_user l_home; do
      a_dot_file=(); a_netrc=(); a_netrc_warn=(); a_bhout=(); a_hdirout=()
      # Skip home directories that reside on a network / remote filesystem
      l_fstype="$(findmnt -no FSTYPE --target "$l_home" 2>/dev/null)"
      case "$l_fstype" in
         nfs|nfs4|cifs|smbfs|smb3|fuse.sshfs|afs|ncpfs|glusterfs|ceph)
            a_output3+=("   - User: \"$l_user\" Home Directory: \"$l_home\" skipped (remote/network filesystem: $l_fstype)")
            continue ;;
      esac
      if [ -d "$l_home" ]; then
         l_group="$(id -gn "$l_user" | xargs)";l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hdfile; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hdfile")" in
                  .forward | .rhost )
                     a_dot_file+=("  - File: \"$l_hdfile\" exists" "
Please review and manually delete this file") ;;
                  .netrc )
                     l_mask='0177'; l_change="u-x,go-rwx"; file_access_fix
                     a_netrc_warn+=("   - File: \"$l_hdfile\" exists") ;;
                  .bash_history )
                     l_mask='0177'; l_change="u-x,go-rwx"; file_access_fix ;;
                  * )
                     l_mask='0133'; l_change="u-x,go-wx"; file_access_fix ;;
               esac
            done < <(stat -Lc '%#a %U %G' "$l_hdfile")
         done < <(find "$l_home" -xdev -type f -name '.*' -print0)
      fi
      [ "${#a_dot_file[@]}" -gt 0 ] && a_output2+=(" - User: \"$l_user\" Home Directory: \"$l_home\"" "${a_dot_file[@]}")
      [ "${#a_netrc_warn[@]}" -gt 0 ] && a_output3+=(" - User: \"$l_user\" Home Directory: \"$l_home\"" "${a_netrc_warn[@]}")
   done <<< "$(printf '%s\n' "${a_user_and_home[@]}")"
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" "  ** WARNING **" "${a_output3[@]}" ""
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}"
}
CIS_COMMANDS

setting 7.2.11 all review 'Ensure local interactive user dot directories access is configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_user_and_home=() # Create array with local users and their home directories
   while read -r l_local_user l_local_user_home; do # Populate array with users and user home location
      [[ -n "$l_local_user" && -n "$l_local_user_home" ]] && a_user_and_home+=("$l_local_user:$l_local_user_home")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_user_and_home[@]}" # Here if we want to look at number of users before proceeding
   [ "${#a_user_and_home[@]}" -gt "$l_maxsize" ] && printf '%s\n' "" "  ** INFO **" \
   "  - \"$l_asize\" Local interactive users found on the system" \
   "  - This may be a long running check" ""
   dir_access_fix()
   {
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         printf '%s\n' "" "  - Directory: \"$l_hddir\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive" \
         "     Updating directory: \"$l_hddir\" to be mode: \"$l_max\" or more restrictive"
         chmod "$l_change" "$l_hddir"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         printf '%s\n' "" "  - Directory: \"$l_hddir\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"" \
         "     Updating directory: \"$l_hddir\" to be owned by \"${l_user//|/ or }\""
         chown "$l_user" "$l_hddir"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         printf '%s\n' "" "  - Directory: \"$l_hddir\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"" \
         "     Updating directory: \"$l_hddir\" to be group owned by \"${l_group//|/ or }\""
         chgrp "$l_group" "$l_hddir"
      fi
   }
   while IFS=: read -r l_user l_home; do
      # Skip home directories that reside on a network / remote filesystem
      l_fstype="$(findmnt -no FSTYPE --target "$l_home" 2>/dev/null)"
      case "$l_fstype" in
         nfs|nfs4|cifs|smbfs|smb3|fuse.sshfs|afs|ncpfs|glusterfs|ceph)
            printf '%s\n' "" "  - User: \"$l_user\" Home Directory: \"$l_home\" skipped (remote/network filesystem: $l_fstype)"
            continue ;;
      esac
      if [ -d "$l_home" ]; then
         l_group="$(id -gn "$l_user" | xargs)";l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hddir; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hddir")" in
                  .ssh )
                     l_mask='0077'; l_change="g-rwx,o-rwx"; dir_access_fix ;;
                  * )
                     l_mask='0027'; l_change="g-w,o-rwx"; dir_access_fix ;;
               esac
            done < <(stat -Lc '%#a %U %G' "$l_hddir")
         done < <(find "$l_home" -xdev -type d -name '.*' -print0)
      fi
   done <<< "$(printf '%s\n' "${a_user_and_home[@]}")"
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
