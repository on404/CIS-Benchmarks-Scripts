#!/usr/bin/env bash
# CIS Oracle Linux 7 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_oracle_linux_7_stig_v1.sh                             list the settings, change nothing
#   ./cat2_oracle_linux_7_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_oracle_linux_7_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_oracle_linux_7_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_oracle_linux_7_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_oracle_linux_7_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_oracle_linux_7_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ol'; WANT_VERSION='7'
NAME='cat2_oracle_linux_7_stig_v1'; PRODUCT='Oracle Linux 7 STIG'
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

TOTAL=87; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2 all review 'OL07-00-010019 The Oracle Linux operating system must ensure cryptographic verification of vendor software packages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo cp /media/cdrom/RPM-GPG-KEY-oracle /etc/pki/rpm-gpg/

sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-oracle
:
CIS_COMMANDS

setting 1.4 all review 'OL07-00-010030 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/01-banner-message

dconf update
:
CIS_COMMANDS

setting 1.5 all review 'OL07-00-010040 The Oracle Linux operating system must display the approved Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/01-banner-message

dconf update
:
CIS_COMMANDS

setting 1.7 all review 'OL07-00-010060 The Oracle Linux operating system must enable a user session lock until that user re-establishes access using established identification and authentication procedures. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

# Set this to true to lock the screen when the screensaver activates
lock-enabled=true

dconf update
:
CIS_COMMANDS

setting 1.8 all review 'OL07-00-010062 The Oracle Linux operating system must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.9 all review 'OL07-00-010061 The Oracle Linux operating system must uniquely identify and must authenticate users using multifactor authentication via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-defaults

dconf update
:
CIS_COMMANDS

setting 1.10 all review 'OL07-00-010063 The Oracle Linux operating system must disable the login screen user list for graphical user interfaces. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/profile/gdm
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults

sudo vi /etc/dconf/db/gdm.d/00-login-screen
[org/gnome/login-screen]
disable-user-list=true

sudo dconf update

sudo systemctl restart gdm
:
CIS_COMMANDS

setting 1.11 all review 'OL07-00-010070 The Oracle Linux operating system must initiate a screensaver after a 15-minute period of inactivity for graphical user interfaces. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

[org/gnome/desktop/session]
# Set the lock time out to 900 seconds before the session is considered idle idle-delay=uint32 900

dconf update
:
CIS_COMMANDS

setting 1.12 all review 'OL07-00-010081 The Oracle Linux operating system must prevent a user from overriding the screensaver lock-delay setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.13 all review 'OL07-00-010082 The Oracle Linux operating system must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.14 all review 'OL07-00-010100 The Oracle Linux operating system must initiate a session lock for the screensaver after a period of inactivity for graphical user interfaces. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.15 all review 'OL07-00-010101 The Oracle Linux operating system must prevent a user from overriding the screensaver idle-activation-enabled setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.16 all review 'OL07-00-010110 The Oracle Linux operating system must initiate a session lock for graphical user interfaces when the screensaver is activated. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.27 all review 'OL07-00-010199 The Oracle Linux operating system must be configured to prevent overwriting of custom authentication configuration settings by the authconfig utility. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo mv /etc/pam.d/system-auth /etc/pam.d/system-auth-ac
sudo mv /etc/pam.d/password-auth /etc/pam.d/password-auth-ac

sudo vi /etc/pam.d/system-auth-local

sudo vi /etc/pam.d/password-auth-local

sudo ln -sf /etc/pam.d/system-auth-local /etc/pam.d/system-auth
sudo ln -sf /etc/pam.d/password-auth-local /etc/pam.d/password-auth

sudo ls -1 /etc/pam.d/{password,system}-auth*
/etc/pam.d/password-auth
/etc/pam.d/password-auth-ac
/etc/pam.d/password-auth-local
/etc/pam.d/system-auth
/etc/pam.d/system-auth-ac
/etc/pam.d/system-auth-local
:
CIS_COMMANDS

setting 1.33 all review 'OL07-00-010240 The Oracle Linux operating system must be configured so that passwords are restricted to a 24 hours/1 day minimum lifetime. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -m 1 [user]
:
CIS_COMMANDS

setting 1.34 all review 'OL07-00-010260 The Oracle Linux operating system must be configured so that existing passwords are restricted to a 60-day maximum lifetime. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -M 60 [user]
:
CIS_COMMANDS

setting 1.35 all review 'OL07-00-010271 The Oracle Linux operating system must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.43 all review 'OL07-00-010339 The Oracle Linux operating system must specify the default "include" directory for the /etc/sudoers file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo
:
CIS_COMMANDS

setting 1.44 all review 'OL07-00-010340 The Oracle Linux operating system must be configured so that users must provide a password for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo

sudo grep -ir nopasswd /etc/sudoers.d
:
CIS_COMMANDS

setting 1.47 all review 'OL07-00-010343 The Oracle Linux operating system must require re-authentication when using the "sudo" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo
:
CIS_COMMANDS

setting 1.48 all review 'OL07-00-010344 The Oracle Linux operating system must not be configured to bypass password requirements for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo vi /etc/pam.d/sudo
:
CIS_COMMANDS

setting 1.49 all review 'OL07-00-010350 The Oracle Linux operating system must be configured so users must re-authenticate for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
visudo

grep -i authenticate /etc/sudoers /etc/sudoers.d/* || true
:
CIS_COMMANDS

setting 1.58 all review 'OL07-00-010483 Oracle Linux operating systems version 7.2 or newer booted with a BIOS must have a unique name for the grub superusers account when booting into single-user and maintenance modes. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.60 all review 'OL07-00-010492 Oracle Linux operating systems version 7.2 or newer booted with United Extensible Firmware Interface (UEFI) must have a unique name for the grub superusers account when booting into single-user mode ... (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
:
CIS_COMMANDS

setting 1.61 all review 'OL07-00-010500 The Oracle Linux operating system must uniquely identify and must authenticate organizational users (or processes acting on behalf of organizational users) using multifactor authentication. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
authconfig --enablesmartcard --smartcardaction=0 --update
authconfig --enablerequiresmartcard -update
:
CIS_COMMANDS

setting 1.64 all review 'OL07-00-020020 The Oracle Linux operating system must prevent nonprivileged users from executing privileged functions to include disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo semanage login -a -s staff_u <username>

sudo semanage login -m -s staff_u <username>

sudo semanage login -a -s user_u <username>

sudo semanage login -m -s user_u <username>
:
CIS_COMMANDS

setting 1.65 all review 'OL07-00-020021 The Oracle Linux operating system must confine SELinux users to roles that conform to least privilege. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo semanage user -m staff_u -R staff_r -R sysadm_r

sudo semanage -m user_u -R user_r
:
CIS_COMMANDS

setting 1.66 all review 'OL07-00-020022 The Oracle Linux operating system must not allow privileged accounts to utilize SSH. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo setsebool -P ssh_sysadm_login off

sudo setsebool -P ssh_sysadm_login on
:
CIS_COMMANDS

setting 1.67 all review 'OL07-00-020023 The Oracle Linux operating system must elevate the SELinux context when an administrator calls the sudo command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo -f /etc/sudoers.d/<customfile>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present mailx
CIS_CHECK
setting 1.68 all review 'OL07-00-020028 The Oracle Linux operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y mailx
:
CIS_COMMANDS

setting 1.69 all review 'OL07-00-020029 The Oracle Linux operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo yum install -y aide

sudo /usr/sbin/aide --init
AIDE, version 0.15.1
### AIDE database at /var/lib/aide/aide.db.new.gz initialized.

sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz

sudo /usr/sbin/aide --check
AIDE, version 0.15.1
### All files match AIDE database. Looks okay!
:
CIS_COMMANDS

setting 1.74 all review 'OL07-00-020100 The Oracle Linux operating system must be configured to disable USB mass storage. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/modprobe.d/usb-storage.conf

vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

setting 1.75 all review 'OL07-00-020101 The Oracle Linux operating system must be configured so that the Datagram Congestion Control Protocol (DCCP) kernel module is disabled unless required. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/modprobe.d/dccp.conf

vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped autofs
cis_svc disabled autofs
CIS_CHECK
setting 1.76 all review 'OL07-00-020110 The Oracle Linux operating system must disable the file system automounter unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl stop autofs
systemctl disable autofs
:
CIS_COMMANDS

setting 1.77 all review 'OL07-00-020111 The Oracle Linux operating system must disable the graphical user interface automounter unless required. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.89 all review 'OL07-00-020320 The Oracle Linux operating system must be configured so that all files and directories have a valid owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown <user> <file>
:
CIS_COMMANDS

setting 1.90 all review 'OL07-00-020330 The Oracle Linux operating system must be configured so that all files and directories have a valid group owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp <group> <file>
:
CIS_COMMANDS

setting 1.92 all review 'OL07-00-020620 The Oracle Linux operating system must be configured so that all local interactive users have a home directory assigned and defined in the /etc/passwd file. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
mkdir /home/smithj
chown smithj /home/smithj
chgrp users /home/smithj
chmod 0750 /home/smithj
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /home/smithj
CIS_CHECK
setting 1.93 all review 'OL07-00-020630 The Oracle Linux operating system must be configured so that all local interactive user home directories have mode 0750 or less permissive. (Manual)' 'CIS marks it as Manual; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/smithj
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner smithj '' /home/smithj
CIS_CHECK
setting 1.94 all review 'OL07-00-020640 The Oracle Linux operating system must be configured so that all local interactive user home directories are owned by their respective users. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
chown smithj /home/smithj
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' users /home/smithj
CIS_CHECK
setting 1.95 all review 'OL07-00-020650 The Oracle Linux operating system must be configured so that all local interactive user home directories are group-owned by the home directory owners primary group. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj
:
CIS_COMMANDS

setting 1.96 all review 'OL07-00-020660 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories have a valid owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chown smithj /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 1.97 all review 'OL07-00-020670 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories are group-owned by a group of which the home directory ... (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj/<file>
:
CIS_COMMANDS

setting 1.98 all review 'OL07-00-020680 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories have a mode of 0750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/smithj/<file>
:
CIS_COMMANDS

setting 1.99 all review 'OL07-00-020690 The Oracle Linux operating system must be configured so that all local initialization files for interactive users are owned by the home directory user or root. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
chown smithj /home/smithj/.[^.]*
:
CIS_COMMANDS

setting 1.100 all review 'OL07-00-020700 The Oracle Linux operating system must be configured so that all local initialization files for local interactive users are be group-owned by the users primary group or root. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj/.[^.]*
:
CIS_COMMANDS

setting 1.101 all review 'OL07-00-020710 The Oracle Linux operating system must be configured so that all local initialization files have mode 0740 or less permissive. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0740 /home/smithj/.[^.]*
:
CIS_COMMANDS

setting 1.103 all review 'OL07-00-020730 The Oracle Linux operating system must be configured so that local initialization files do not execute world-writable programs. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 <file>
:
CIS_COMMANDS

setting 1.104 all review 'OL07-00-020900 The Oracle Linux operating system must be configured so that all system device files are correctly labeled to prevent unauthorized modification. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
rpm -qf <filename>

sudo yum reinstall <packagename>

sudo rpm -Uvh <packagename>
:
CIS_COMMANDS

setting 1.113 all review 'OL07-00-021100 The Oracle Linux operating system must have cron logging implemented. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/cron.allow
CIS_CHECK
setting 1.114 all review 'OL07-00-021110 The Oracle Linux operating system must be configured so that the cron.allow file, if it exists, is owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown root /etc/cron.allow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/cron.allow
CIS_CHECK
setting 1.115 all review 'OL07-00-021120 The Oracle Linux operating system must be configured so that the cron.allow file, if it exists, is group-owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chgrp root /etc/cron.allow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled kdump.service
CIS_CHECK
setting 1.116 all review 'OL07-00-021300 The Oracle Linux operating system must disable Kernel core dumps unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable kdump.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc running auditd.service
CIS_CHECK
setting 1.127 all review 'OL07-00-030000 The Oracle Linux operating system must be configured so that auditing is configured to produce records containing information to establish what type of events occurred, where the events occurred, the ... (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl start auditd.service
:
CIS_COMMANDS

setting 1.128 all review 'OL07-00-030010 The Oracle Linux operating system must shut down upon audit processing failure, unless availability is an overriding concern (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
auditctl -f 2

auditctl -f 1
:
CIS_COMMANDS

setting 1.129 all review 'OL07-00-030201 The Oracle Linux operating system must be configured to off-load audit logs onto a different system or storage media from the system being audited. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 1.130 all review 'OL07-00-030210 The Oracle Linux operating system must take appropriate action when the remote logging buffer is full. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 1.131 all review 'OL07-00-030211 The Oracle Linux operating system must label all off-loaded audit logs before sending them to the central log server. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 1.136 all review 'OL07-00-030330 The Oracle Linux operating system must initiate an action to notify the System Administrator (SA) and Information System Security Officer (ISSO), at a minimum, when allocated audit record storage ... (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.166 all review 'OL07-00-030805 OL 7 must audit any script or executable called by cron as root or by any privileged user. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.176 all review 'OL07-00-030874 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart auditd
:
CIS_COMMANDS

setting 1.184 all review 'OL07-00-040160 The Oracle Linux operating system must be configured so that all network connections associated with a communication session are terminated at the end of the session or after 15 minutes of inactivity ... (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
#!/bin/bash
declare -xr TMOUT=600
CIS_COMMANDS

setting 1.189 all review 'OL07-00-040201 The Oracle Linux operating system must implement virtual address space randomization. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-server.x86_64
CIS_CHECK
setting 1.190 all review 'OL07-00-040300 The Oracle Linux operating system must be configured so that all networked systems have SSH installed. (Manual)' 'CIS marks it as Manual; it can cut off remote access' <<'CIS_COMMANDS'
set -e
yum install -y openssh-server.x86_64
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled sshd.service
CIS_CHECK
setting 1.191 all review 'OL07-00-040310 The Oracle Linux operating system must be configured so that all networked systems use SSH for confidentiality and integrity of transmitted and received information as well as information during ... (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl enable sshd.service
:
CIS_COMMANDS

setting 1.201 all review 'OL07-00-040410 The Oracle Linux operating system must be configured so that the SSH public host key files have mode 0644 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/ssh/*.key.pub
:
CIS_COMMANDS

setting 1.202 all review 'OL07-00-040420 The Oracle Linux operating system must be configured so the SSH private host key files have mode 0640 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0640 /path/to/file/ssh_host*key
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc running ntpd
cis_svc running chronyd.service
CIS_CHECK
setting 1.208 all review 'OL07-00-040500 The Oracle Linux operating system must, for networked systems, synchronize clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers, a ... (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart ntpd

systemctl start ntpd

systemctl restart chronyd.service

systemctl start chronyd.service
:
CIS_COMMANDS

setting 1.209 all review 'OL07-00-040510 The Oracle Linux operating system must protect against or limit the effects of Denial of Service (DoS) attacks by validating the operating system is implementing rate-limiting measures on impacted ... (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld
cis_svc running firewalld
CIS_CHECK
setting 1.210 all review 'OL07-00-040520 The Oracle Linux operating system must enable an application firewall, if available. (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum install -y firewalld

systemctl start firewalld
:
CIS_COMMANDS

setting 1.215 all review 'OL07-00-040610 The Oracle Linux operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -system
:
CIS_COMMANDS

setting 1.216 all review 'OL07-00-040611 The Oracle Linux operating system must use a reverse-path filter for IPv4 network traffic when possible on all interfaces. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.217 all review 'OL07-00-040612 The Oracle Linux operating system must use a reverse-path filter for IPv4 network traffic when possible by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.218 all review 'OL07-00-040620 The Oracle Linux operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.219 all review 'OL07-00-040630 The Oracle Linux operating system must not respond to Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.220 all review 'OL07-00-040640 The Oracle Linux operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.221 all review 'OL07-00-040641 The Oracle Linux operating system must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.222 all review 'OL07-00-040650 The Oracle Linux operating system must not allow interfaces to perform Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.223 all review 'OL07-00-040660 The Oracle Linux operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.225 all review 'OL07-00-040680 The Oracle Linux operating system must be configured to prevent unrestricted mail relaying. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 1.228 all review 'OL07-00-040710 The Oracle Linux operating system must be configured so that remote X connections are disabled, unless to fulfill documented and validated mission requirements. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart sshd
:
CIS_COMMANDS

setting 1.230 all review 'OL07-00-040712 The Oracle Linux operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd
:
CIS_COMMANDS

setting 1.232 all review 'OL07-00-040730 The Oracle Linux operating system must not have a graphical display manager installed unless approved. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
sudo systemctl set-default multi-user.target
sudo yum remove -y xorg-x11-server-Xorg xorg-x11-server-common xorg-x11-server-utils
:
CIS_COMMANDS

setting 1.233 all review 'OL07-00-040740 The Oracle Linux operating system must not be performing packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.238 all review 'OL07-00-040830 The Oracle Linux operating system must not forward IPv6 source-routed packets. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pam_pkcs11
CIS_CHECK
setting 1.239 all review 'OL07-00-041001 The Oracle Linux operating system must have the required packages for multifactor authentication installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
yum install -y pam_pkcs11
:
CIS_COMMANDS

setting 1.243 all review 'OL07-00-910055 The Oracle Linux operating system must protect audit information from unauthorized read, modification, or deletion. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0600 [audit_file]

chown root:root [audit_file]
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
