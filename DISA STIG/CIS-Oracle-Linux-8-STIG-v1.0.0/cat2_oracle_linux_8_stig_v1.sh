#!/usr/bin/env bash
# CIS Oracle Linux 8 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_oracle_linux_8_stig_v1.sh                             list the settings, change nothing
#   ./cat2_oracle_linux_8_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_oracle_linux_8_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_oracle_linux_8_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_oracle_linux_8_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_oracle_linux_8_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_oracle_linux_8_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ol'; WANT_VERSION='8'
NAME='cat2_oracle_linux_8_stig_v1'; PRODUCT='Oracle Linux 8 STIG'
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

TOTAL=207; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.3 all review 'OL08-00-010019 OL 8 must ensure cryptographic verification of vendor software packages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo cp /media/cdrom/RPM-GPG-KEY-oracle /etc/pki/rpm-gpg/

sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-oracle
:
CIS_COMMANDS

setting 1.7 all review 'OL08-00-010050 OL 8 must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.8 all review 'OL08-00-010049 OL 8 must display a banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/01-banner-message

sudo dconf update
:
CIS_COMMANDS

setting 1.10 all review 'OL08-00-010070 All OL 8 remote access methods must be monitored. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo yum install -y rsyslog

sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.12 all review 'OL08-00-010100 OL 8, for certificate-based authentication, must enforce authorized access to the corresponding private key. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ssh-keygen -n [passphrase]
:
CIS_COMMANDS

setting 1.18 all review 'OL08-00-010141 OL 8 operating systems booted with United Extensible Firmware Interface (UEFI) must have a unique name for the grub superusers account when booting into single-user mode and maintenance. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
:
CIS_COMMANDS

setting 1.19 all review 'OL08-00-010149 OL 8 operating systems booted with a BIOS must have a unique name for the grub superusers account when booting into single-user and maintenance modes. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent krb5-workstation
CIS_CHECK
setting 1.26 all review 'OL08-00-010162 The krb5-workstation package must not be installed on OL 8. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y krb5-workstation
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent krb5-server
CIS_CHECK
setting 1.27 all review 'OL08-00-010163 The krb5-server package must not be installed on OL 8. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y krb5-server
:
CIS_COMMANDS

setting 1.30 all review 'OL08-00-010190 A sticky bit must be set on all OL 8 public directories to prevent unauthorized and unintended information transferred via shared system resources. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 1777 [World-Writable Directory]
:
CIS_COMMANDS

setting 1.31 all review 'OL08-00-010200 OL 8 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.32 all review 'OL08-00-010201 OL 8 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/messages
CIS_CHECK
setting 1.33 all review 'OL08-00-010210 The OL 8 "/var/log/messages" file must have mode 0640 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/messages
CIS_CHECK
setting 1.34 all review 'OL08-00-010220 The OL 8 "/var/log/messages" file must be owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/messages
CIS_CHECK
setting 1.35 all review 'OL08-00-010230 The OL 8 "/var/log/messages" file must be group-owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 1.36 all review 'OL08-00-010240 The OL 8 "/var/log" directory must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 1.37 all review 'OL08-00-010250 The OL 8 "/var/log" directory must be owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log
CIS_CHECK
setting 1.38 all review 'OL08-00-010260 The OL 8 "/var/log" directory must be group-owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log
:
CIS_COMMANDS

setting 1.39 all review 'OL08-00-010287 The OL 8 SSH daemon must be configured to use system-wide crypto policies. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
CRYPTO_POLICY=
:
CIS_COMMANDS

setting 1.43 all review 'OL08-00-010293 The OL 8 operating system must implement DoD-approved encryption in the OpenSSL package. (Manual)' 'CIS marks it as Manual; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
sudo fips-mode-setup --enable
:
CIS_COMMANDS

setting 1.46 all review 'OL08-00-010300 OL 8 system commands must have mode 755 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [FILE]
:
CIS_COMMANDS

setting 1.47 all review 'OL08-00-010310 OL 8 system commands must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.48 all review 'OL08-00-010320 OL 8 system commands must be group-owned by root or a system account. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.49 all review 'OL08-00-010330 OL 8 library files must have mode 755 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [FILE]
:
CIS_COMMANDS

setting 1.50 all review 'OL08-00-010331 OL 8 library directories must have mode 755 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.51 all review 'OL08-00-010340 OL 8 library files must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.52 all review 'OL08-00-010341 OL 8 library directories must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [DIRECTORY]
:
CIS_COMMANDS

setting 1.53 all review 'OL08-00-010350 OL 8 library files must be group-owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.54 all review 'OL08-00-010351 OL 8 library directories must be group-owned by root or a system account. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [DIRECTORY]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present mailx
CIS_CHECK
setting 1.55 all review 'OL08-00-010358 OL 8 must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y mailx
:
CIS_COMMANDS

setting 1.56 all review 'OL08-00-010359 The OL 8 operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo yum install -y aide

sudo /usr/sbin/aide --init

sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz

sudo /usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.57 all review 'OL08-00-010360 The OL 8 file integrity tool must notify the system administrator (SA) when changes to the baseline configuration or anomalies in the operation of any security functions are discovered within an ... (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.d/aide
#!/bin/bash
/usr/sbin/aide --check |/bin/mail -s "$HOSTNAME - Daily AIDE integrity check run" root@example_server_name.mil
:
CIS_COMMANDS

setting 1.60 all review 'OL08-00-010372 OL 8 must prevent the loading of a new kernel for later execution. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.61 all review 'OL08-00-010373 OL 8 must enable kernel parameters to enforce Discretionary Access Control (DAC) on symlinks. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.64 all review 'OL08-00-010374 OL 8 must enable kernel parameters to enforce Discretionary Access Control (DAC) on hardlinks. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.65 all review 'OL08-00-010379 OL 8 must specify the default "include" directory for the /etc/sudoers file. (Manual)' 'CIS marks it as Manual; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo
:
CIS_COMMANDS

setting 1.66 all review 'OL08-00-010380 OL 8 must require users to provide a password for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo

sudo grep -ir nopasswd /etc/sudoers.d
:
CIS_COMMANDS

setting 1.70 all review 'OL08-00-010384 OL 8 must require reauthentication when using the "sudo" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo
:
CIS_COMMANDS

setting 1.71 all review 'OL08-00-010385 The OL 8 operating system must not be configured to bypass password requirements for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo vi /etc/pam.d/sudo
:
CIS_COMMANDS

setting 1.73 all review 'OL08-00-010400 OL 8 must implement certificate status checking for multifactor authentication. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc
CIS_CHECK
setting 1.74 all review 'OL08-00-010410 OL 8 must accept Personal Identity Verification (PIV) credentials. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y opensc
:
CIS_COMMANDS

setting 1.76 all review 'OL08-00-010421 OL 8 must clear the page allocator to prevent use-after-free attacks. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.77 all review 'OL08-00-010422 OL 8 must disable virtual syscalls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.78 all review 'OL08-00-010423 OL 8 must clear memory when it is freed to prevent use-after-free attacks. (Manual)' 'CIS marks it as Manual; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="init_on_free=1"

sudo grub2-mkconfig -o /boot/grub2/grub.cfg

sudo reboot
:
CIS_COMMANDS

setting 1.79 all review 'OL08-00-010424 OL 8 must not let Meltdown and Spectre exploit critical vulnerabilities in modern processors. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --default-kernel
/boot/vmlinuz-5.4.17-2011.1.2.el8uek.x86_64

sudo grubby --update-kernel=<path-to-default-kernel>  --remove-args=mitigations=off
:
CIS_COMMANDS

setting 1.80 all review 'OL08-00-010430 OL 8 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.87 all review 'OL08-00-010480 The OL 8 SSH public host key files must have mode "0644" or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/ssh/*key.pub

sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.88 all review 'OL08-00-010490 The OL 8 SSH private host key files must have mode "0640" or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/ssh/ssh_host*key

sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.89 all review 'OL08-00-010500 The OL 8 SSH daemon must perform strict mode checking of home directory configuration files. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.90 all review 'OL08-00-010520 The OL 8 SSH daemon must not allow authentication using known host'\''s authentication. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.91 all review 'OL08-00-010521 The OL 8 SSH daemon must not allow Kerberos authentication, except to fulfill documented and validated mission requirements. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.92 all review 'OL08-00-010522 The OL 8 SSH daemon must not allow GSSAPI authentication, except to fulfill documented and validated mission requirements. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.98 all review 'OL08-00-010550 OL 8 must not permit direct logons to the root account using remote access via SSH. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc running rsyslog.service
cis_svc enabled rsyslog.service
CIS_CHECK
setting 1.99 all review 'OL08-00-010561 OL 8 must have the rsyslog service enabled and active. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl start rsyslog.service
sudo systemctl enable rsyslog.service
:
CIS_COMMANDS

setting 1.111 all review 'OL08-00-010660 Local OL 8 initialization files must not execute world-writable programs. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 <file>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled kdump.service
CIS_CHECK
setting 1.112 all review 'OL08-00-010670 OL 8 must disable kernel dumps unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.113 all review 'OL08-00-010671 OL 8 must disable the "kernel.core_pattern". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.114 all review 'OL08-00-010672 OL 8 must disable acquiring, saving, and processing core dumps. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now systemd-coredump.socket
sudo systemctl mask systemd-coredump.socket
Created symlink /etc/systemd/system/systemd-coredump.socket -> /dev/null
:
CIS_COMMANDS

setting 1.118 all review 'OL08-00-010680 For OL 8 systems using Domain Name Servers (DNS) resolution, at least two name servers must be configured. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo echo -n > /etc/resolv.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /home/smithj
CIS_CHECK
setting 1.123 all review 'OL08-00-010730 All OL 8 local interactive user home directories must have mode "0750" or less permissive. (Manual)' 'CIS marks it as Manual; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /home/smithj
:
CIS_COMMANDS

setting 1.124 all review 'OL08-00-010731 All OL 8 local interactive user home directory files must have mode "0750" or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /home/smithj/<file or directory>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' users /home/smithj
CIS_CHECK
setting 1.125 all review 'OL08-00-010740 All OL 8 local interactive user home directories must be group-owned by the home directory owner'\''s primary group. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chgrp users /home/smithj
:
CIS_COMMANDS

setting 1.127 all review 'OL08-00-010750 All OL 8 local interactive user home directories defined in the "/etc/passwd" file must exist. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo mkdir /home/smithj
sudo chown smithj /home/smithj
sudo chgrp users /home/smithj
sudo chmod 0750 /home/smithj
:
CIS_COMMANDS

setting 1.128 all review 'OL08-00-010741 OL 8 must be configured so that all files and directories contained in local interactive user home directories are group-owned by a group of which the home directory owner is a member. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chgrp smithj /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 1.129 all review 'OL08-00-010780 All OL 8 files and directories must have a valid owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown <user> <file>
:
CIS_COMMANDS

setting 1.130 all review 'OL08-00-010790 All OL 8 files and directories must have a valid group owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp <group> <file>
:
CIS_COMMANDS

setting 1.131 all review 'OL08-00-010770 All OL 8 local initialization files must have mode "0740" or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chmod 0740 /home/smithj/.<INIT_FILE>
:
CIS_COMMANDS

setting 1.135 all review 'OL08-00-020000 OL 8 temporary user accounts must be provisioned with an expiration time of 72 hours or less. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E `date -d "+3 days" +%Y-%m-%d` system_account_name
:
CIS_COMMANDS

setting 1.136 all review 'OL08-00-020010 OL 8 systems below version 8.2 must automatically lock an account when three unsuccessful logon attempts occur. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.138 all review 'OL08-00-020012 OL 8 systems below version 8.2 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.140 all review 'OL08-00-020014 OL 8 systems below version 8.2 must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.142 all review 'OL08-00-020016 OL 8 systems below version 8.2 must ensure account lockouts persist. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.144 all review 'OL08-00-020018 OL 8 systems below version 8.2 must prevent system messages from being presented when three unsuccessful logon attempts occur. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.146 all review 'OL08-00-020020 OL 8 systems below version 8.2 must log user name information when unsuccessful logon attempts occur. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.148 all review 'OL08-00-020022 OL 8 systems below version 8.2 must include root when automatically locking an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a ... (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.153 all review 'OL08-00-020027 OL 8 systems, versions 8.2 and above, must configure SELinux context type to allow the use of a non-default faillock tally directory. (Manual)' 'CIS marks it as Manual; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo mkdir /var/log/faillock

sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

sudo restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 1.154 all review 'OL08-00-020028 OL 8 systems below version 8.2 must configure SELinux context type to allow the use of a non-default faillock tally directory. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

sudo restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 1.155 all review 'OL08-00-020030 OL 8 must enable a user session lock until that user reestablishes access using established identification and authentication procedures for graphical user sessions. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-screensaver

# Set this to true to lock the screen when the screensaver activates
lock-enabled=true

sudo dconf update
:
CIS_COMMANDS

setting 1.156 all review 'OL08-00-020031 OL 8 must initiate a session lock for graphical user interfaces when the screensaver is activated. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/00-screensaver [org/gnome/desktop/screensaver]
lock-delay=uint32 5

sudo dconf update
:
CIS_COMMANDS

setting 1.157 all review 'OL08-00-020032 OL 8 must disable the user list at logon for graphical user interfaces. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/02-login-screen
[org/gnome/login-screen]
disable-user-list=true

sudo dconf update
:
CIS_COMMANDS

setting 1.158 all review 'OL08-00-020035 OL 8 must terminate idle user sessions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart systemd-logind
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present kbd.x86_64
CIS_CHECK
setting 1.159 all review 'OL08-00-020043 OL 8 must enable a user session lock until that user reestablishes access using established identification and authentication procedures for command line sessions. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo yum install -y kbd.x86_64
:
CIS_COMMANDS

setting 1.160 all review 'OL08-00-020050 OL 8 must be able to initiate directly a session lock for all connection types using smartcard when the smartcard is removed. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect select sssd with-smartcard with-smartcard-lock-on-removal

sudo dconf update
:
CIS_COMMANDS

setting 1.161 all review 'OL08-00-020060 OL 8 must automatically lock graphical user sessions after 15 minutes of inactivity. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/00-screensaver

[org/gnome/desktop/session]
# Set the lock time out to 900 seconds before the session is considered idle idle-delay=uint32 900

sudo dconf update
:
CIS_COMMANDS

setting 1.162 all review 'OL08-00-020080 OL 8 must prevent a user from overriding the session lock-delay setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.163 all review 'OL08-00-020081 OL 8 must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.164 all review 'OL08-00-020082 OL 8 must prevent a user from overriding the session lock-enabled setting for the graphical user interface. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.165 all review 'OL08-00-020090 OL 8 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.178 all review 'OL08-00-020180 OL 8 passwords for new users or password changes must have a 24 hours/one day minimum password lifetime restriction in "/etc/shadow". (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -m 1 [user]
:
CIS_COMMANDS

setting 1.181 all review 'OL08-00-020210 OL 8 user account passwords must be configured so that existing passwords are restricted to a 60-day maximum lifetime. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -M 60 [user]
:
CIS_COMMANDS

setting 1.185 all review 'OL08-00-020250 OL 8 must implement multifactor authentication for access to interactive accounts. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /usr/bin/lastlog
CIS_CHECK
setting 1.188 all review 'OL08-00-020262 The OL 8 lastlog command must have a mode of "0750" or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /usr/bin/lastlog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /usr/bin/lastlog
CIS_CHECK
setting 1.189 all review 'OL08-00-020263 The OL 8 lastlog command must be owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chown root /usr/bin/lastlog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /usr/bin/lastlog
CIS_CHECK
setting 1.190 all review 'OL08-00-020264 The OL 8 lastlog command must be group-owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chgrp root /usr/bin/lastlog
:
CIS_COMMANDS

setting 1.191 all review 'OL08-00-020270 OL 8 must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.205 all review 'OL08-00-030000 The OL 8 audit system must be configured to audit the execution of privileged functions and prevent all software from executing at higher privilege levels than users executing the software. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.206 all review 'OL08-00-030010 Cron logging must be implemented in OL 8. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.214 all review 'OL08-00-030070 OL 8 audit logs must have a mode of "0600" or less permissive to prevent unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 [audit_log_file]
:
CIS_COMMANDS

setting 1.215 all review 'OL08-00-030080 OL 8 audit logs must be owned by root to prevent unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_log_file]
:
CIS_COMMANDS

setting 1.216 all review 'OL08-00-030090 OL 8 audit logs must be group-owned by root to prevent unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_log_file]
:
CIS_COMMANDS

setting 1.217 all review 'OL08-00-030100 The OL 8 audit log directory must be owned by root to prevent unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_log_directory]
:
CIS_COMMANDS

setting 1.218 all review 'OL08-00-030110 The OL 8 audit log directory must be group-owned by root to prevent unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_log_directory]
:
CIS_COMMANDS

setting 1.219 all review 'OL08-00-030120 The OL 8 audit log directory must have a mode of 0700 or less permissive to prevent unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0700 [audit_log_directory]
:
CIS_COMMANDS

setting 1.222 all review 'OL08-00-030130 OL 8 must generate audit records for all account creation events that affect "/etc/shadow". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.223 all review 'OL08-00-030140 OL 8 must generate audit records for all account creation events that affect "/etc/security/opasswd". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.224 all review 'OL08-00-030150 OL 8 must generate audit records for all account creation events that affect "/etc/passwd". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.225 all review 'OL08-00-030160 OL 8 must generate audit records for all account creation events that affect "/etc/gshadow". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.226 all review 'OL08-00-030170 OL 8 must generate audit records for all account creation events that affect "/etc/group". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.227 all review 'OL08-00-030171 OL 8 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.228 all review 'OL08-00-030172 OL 8 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers.d/". (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audit
CIS_CHECK
setting 1.229 all review 'OL08-00-030180 The OL 8 audit package must be installed. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo yum install -y audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled auditd.service
cis_svc running auditd.service
CIS_CHECK
setting 1.230 all review 'OL08-00-030181 OL 8 audit records must contain information to establish what type of events occurred, the source of events, where events occurred, and the outcome of events. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd.service
sudo systemctl start auditd.service
:
CIS_COMMANDS

setting 1.231 all review 'OL08-00-030190 OL 8 must generate audit records for any use of the "su" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.232 all review 'OL08-00-030200 The OL 8 audit system must be configured to audit any use of the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and "lremovexattr" system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.233 all review 'OL08-00-030250 OL 8 must generate audit records for any use of the "chage" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.234 all review 'OL08-00-030260 OL 8 must generate audit records for any uses of the "chcon" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.235 all review 'OL08-00-030280 OL 8 must generate audit records for any use of the "ssh-agent" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.236 all review 'OL08-00-030290 OL 8 must generate audit records for any use of the "passwd" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.237 all review 'OL08-00-030300 OL 8 must generate audit records for any use of the "mount" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.238 all review 'OL08-00-030301 OL 8 must generate audit records for any use of the "umount" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.239 all review 'OL08-00-030302 OL 8 must generate audit records for any use of the "mount" syscall. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.240 all review 'OL08-00-030310 OL 8 must generate audit records for any use of the "unix_update" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.241 all review 'OL08-00-030311 OL 8 must generate audit records for any use of the "postdrop" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.242 all review 'OL08-00-030312 OL 8 must generate audit records for any use of the "postqueue" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.243 all review 'OL08-00-030313 OL 8 must generate audit records for any use of the "semanage" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.244 all review 'OL08-00-030314 OL 8 must generate audit records for any use of the "setfiles" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.245 all review 'OL08-00-030315 OL 8 must generate audit records for any use of the "userhelper" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.246 all review 'OL08-00-030316 OL 8 must generate audit records for any use of the "setsebool" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.247 all review 'OL08-00-030317 OL 8 must generate audit records for any use of the "unix_chkpwd" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.248 all review 'OL08-00-030320 OL 8 must generate audit records for any use of the "ssh-keysign" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.249 all review 'OL08-00-030330 OL 8 must generate audit records for any use of the "setfacl" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.250 all review 'OL08-00-030340 OL 8 must generate audit records for any use of the "pam_timestamp_check" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.251 all review 'OL08-00-030350 OL 8 must generate audit records for any use of the "newgrp" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.252 all review 'OL08-00-030360 OL 8 must generate audit records for any use of the "init_module" and "finit_module" system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.253 all review 'OL08-00-030361 OL 8 must generate audit records for any use of the "rename", "unlink", "rmdir", "renameat", and "unlinkat" system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.254 all review 'OL08-00-030370 OL 8 must generate audit records for any use of the "gpasswd" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.255 all review 'OL08-00-030390 OL 8 must generate audit records for any use of the delete_module syscall. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.256 all review 'OL08-00-030400 OL 8 must generate audit records for any use of the "crontab" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.257 all review 'OL08-00-030410 OL 8 must generate audit records for any use of the "chsh" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.258 all review 'OL08-00-030420 OL 8 must generate audit records for any use of the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.259 all review 'OL08-00-030480 OL 8 must generate audit records for any use of the "chown", "fchown", "fchownat", and "lchown" system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.260 all review 'OL08-00-030490 OL 8 must generate audit records for any use of the "chmod", "fchmod", and "fchmodat" system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.261 all review 'OL08-00-030550 OL 8 must generate audit records for any use of the "sudo" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.262 all review 'OL08-00-030560 OL 8 must generate audit records for any use of the "usermod" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.263 all review 'OL08-00-030570 OL 8 must generate audit records for any use of the "chacl" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.264 all review 'OL08-00-030580 OL 8 must generate audit records for any use of the "kmod" command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.265 all review 'OL08-00-030590 OL 8 must generate audit records for any attempted modifications to the "faillock" log file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.266 all review 'OL08-00-030600 OL 8 must generate audit records for any attempted modifications to the "lastlog" file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.267 all review 'OL08-00-030601 OL 8 must enable auditing of processes that start prior to the audit daemon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="audit=1"
:
CIS_COMMANDS

setting 1.270 all review 'OL08-00-030610 OL 8 must allow only the Information System Security Manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/audit/rules.d/*.rules
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.271 all review 'OL08-00-030620 OL 8 audit tools must have a mode of "0755" or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 1.272 all review 'OL08-00-030630 OL 8 audit tools must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_tool]
:
CIS_COMMANDS

setting 1.273 all review 'OL08-00-030640 OL 8 audit tools must be group-owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.274 all review 'OL08-00-030650 OL 8 must use cryptographic mechanisms to protect the integrity of audit tools. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
Audit Tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/rsyslogd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog
CIS_CHECK
setting 1.276 all review 'OL08-00-030670 OL 8 must have the packages required for offloading audit logs installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y rsyslog
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog-gnutls
CIS_CHECK
setting 1.277 all review 'OL08-00-030680 OL 8 must have the packages required for encrypting offloaded audit logs installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y rsyslog-gnutls
:
CIS_COMMANDS

setting 1.288 all review 'OL08-00-040001 OL 8 must not have any automated bug reporting tools installed. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y abrt*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent sendmail
CIS_CHECK
setting 1.289 all review 'OL08-00-040002 OL 8 must not have the sendmail package installed. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y sendmail
:
CIS_COMMANDS

setting 1.293 all review 'OL08-00-040021 OL 8 must not have the asynchronous transfer mode (ATM) kernel module installed if not required for operational support. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/modprobe.d/atm.conf

sudo vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

setting 1.294 all review 'OL08-00-040022 OL 8 must not have the Controller Area Network (CAN) kernel module installed if not required for operational support. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/modprobe.d/can.conf

sudo vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

setting 1.295 all review 'OL08-00-040023 OL 8 must not have the stream control transmission protocol (SCTP) kernel module installed if not required for operational support. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/modprobe.d/sctp.conf

sudo vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped autofs
cis_svc disabled autofs
CIS_CHECK
setting 1.300 all review 'OL08-00-040070 The OL 8 file system automounter must be disabled unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl stop autofs
sudo systemctl disable autofs
:
CIS_COMMANDS

setting 1.301 all review 'OL08-00-040080 OL 8 must be configured to disable the ability to use USB mass storage devices. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

setting 1.302 all review 'OL08-00-040090 An OL 8 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --reload

sudo firewall-cmd --set-default-zone=[custom]

sudo firewall-cmd --permanent --zone=[custom] --change-interface=ens33

sudo firewall-cmd --reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld.noarch
CIS_CHECK
setting 1.303 all review 'OL08-00-040100 A firewall must be installed on OL 8. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y firewalld.noarch
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 1.304 all review 'OL08-00-040101 A firewall must be active on OL 8. (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable firewalld
sudo systemctl start firewalld
:
CIS_COMMANDS

setting 1.305 all review 'OL08-00-040110 OL 8 wireless network adapters must be disabled. (Manual)' 'CIS marks it as Manual; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
sudo nmcli radio all off
:
CIS_COMMANDS

setting 1.306 all review 'OL08-00-040111 OL 8 Bluetooth must be disabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/blacklist.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present fapolicyd.x86_64
CIS_CHECK
setting 1.322 all review 'OL08-00-040135 The OL 8 "fapolicy" module must be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo yum install -y fapolicyd.x86_64
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled fapolicyd
cis_svc running fapolicyd
CIS_CHECK
setting 1.323 all review 'OL08-00-040136 The OL 8 "fapolicy" module must be enabled. (Manual)' 'CIS marks it as Manual; it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now fapolicyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present usbguard.x86_64
CIS_CHECK
setting 1.325 all review 'OL08-00-040139 OL 8 must have the USBGuard installed. (Manual)' 'CIS marks it as Manual; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
sudo yum install -y usbguard.x86_64
:
CIS_COMMANDS

setting 1.326 all review 'OL08-00-040140 OL 8 must block unauthorized peripherals before establishing a connection. (Manual)' 'CIS marks it as Manual; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
usbguard generate-policy > /etc/usbguard/rules.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled usbguard.service
cis_svc running usbguard.service
CIS_CHECK
setting 1.327 all review 'OL08-00-040141 OL 8 must enable the USBGuard. (Manual)' 'CIS marks it as Manual; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
sudo systemctl enable usbguard.service
sudo systemctl start usbguard.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-server.x86_64
CIS_CHECK
setting 1.329 all review 'OL08-00-040159 All OL 8 networked systems must have SSH installed. (Manual)' 'CIS marks it as Manual; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo yum install -y openssh-server.x86_64
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled sshd.service
CIS_CHECK
setting 1.330 all review 'OL08-00-040160 All OL 8 networked systems must have and implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for transmission. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl enable sshd.service
:
CIS_COMMANDS

setting 1.331 all review 'OL08-00-040161 OL 8 must force a frequent session key renegotiation for SSH connections to the server. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.334 all review 'OL08-00-040172 OL 8 must disable the systemd Ctrl-Alt-Delete burst key sequence. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.accept_redirects 0
CIS_CHECK
setting 1.338 all review 'OL08-00-040209 OL 8 must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.accept_redirects=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.default.accept_redirects 0
CIS_CHECK
setting 1.339 all review 'OL08-00-040210 OL 8 must prevent IPv6 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_redirects=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.send_redirects 0
CIS_CHECK
setting 1.340 all review 'OL08-00-040220 OL 8 must not send Internet Control Message Protocol (ICMP) redirects. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.send_redirects=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.icmp_echo_ignore_broadcasts 1
CIS_CHECK
setting 1.341 all review 'OL08-00-040230 OL 8 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.accept_source_route 0
CIS_CHECK
setting 1.342 all review 'OL08-00-040239 OL 8 must not forward IPv4 source-routed packets. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.accept_source_route=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.all.accept_source_route 0
CIS_CHECK
setting 1.343 all review 'OL08-00-040240 OL 8 must not forward IPv6 source-routed packets. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_source_route=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.accept_source_route 0
CIS_CHECK
setting 1.344 all review 'OL08-00-040249 OL 8 must not forward IPv4 source-routed packets by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.accept_source_route=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.default.accept_source_route 0
CIS_CHECK
setting 1.345 all review 'OL08-00-040250 OL 8 must not forward IPv6 source-routed packets by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_source_route=0
:
CIS_COMMANDS

setting 1.346 all review 'OL08-00-040259 OL 8 must not enable IPv4 packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.all.forwarding 0
CIS_CHECK
setting 1.347 all review 'OL08-00-040260 OL 8 must not enable IPv6 packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.forwarding=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.all.accept_ra 0
CIS_CHECK
setting 1.348 all review 'OL08-00-040261 OL 8 must not accept router advertisements on all IPv6 interfaces. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_ra=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.default.accept_ra 0
CIS_CHECK
setting 1.349 all review 'OL08-00-040262 OL 8 must not accept router advertisements on all IPv6 interfaces by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_ra=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.default.send_redirects 0
CIS_CHECK
setting 1.350 all review 'OL08-00-040270 OL 8 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.send_redirects=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.conf.all.accept_redirects 0
CIS_CHECK
setting 1.351 all review 'OL08-00-040279 OL 8 must ignore IPv4 Internet Control Message Protocol (ICMP) redirect messages. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.accept_redirects=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv6.conf.all.accept_redirects 0
CIS_CHECK
setting 1.352 all review 'OL08-00-040280 OL 8 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_redirects=0
:
CIS_COMMANDS

setting 1.353 all review 'OL08-00-040281 OL 8 must disable access to the network "bpf" syscall from unprivileged processes. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.354 all review 'OL08-00-040282 OL 8 must restrict the use of "ptrace" to descendant processes. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.355 all review 'OL08-00-040283 OL 8 must restrict exposed kernel pointer addresses access. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.356 all review 'OL08-00-040284 OL 8 must disable the use of user namespaces. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.357 all review 'OL08-00-040285 OL 8 must use reverse path filtering on all IPv4 interfaces. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.358 all review 'OL08-00-040286 OL 8 must enable hardening for the Berkeley Packet Filter Just-in-time compiler. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.359 all review 'OL08-00-040290 OL 8 must be configured to prevent unrestricted mail relaying. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 1.362 all review 'OL08-00-040320 The graphical display manager must not be installed on OL 8 unless approved. (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo rpm -e xorg-x11-server-common
:
CIS_COMMANDS

setting 1.363 all review 'OL08-00-040321 The graphical display manager must not be the default target on OL 8 unless approved. (Manual)' 'CIS marks it as Manual; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
sudo systemctl set-default multi-user.target
:
CIS_COMMANDS

setting 1.364 all review 'OL08-00-040330 OL 8 network interfaces must not be in promiscuous mode. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 1.365 all review 'OL08-00-040340 OL 8 remote X connections for interactive users must be disabled unless to fulfill documented and validated mission requirements. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gssproxy
CIS_CHECK
setting 1.370 all review 'OL08-00-040370 OL 8 must not have the "gssproxy" package installed if not required for operational support. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y gssproxy
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent iprutils
CIS_CHECK
setting 1.371 all review 'OL08-00-040380 OL 8 must not have the "iprutils" package installed if not required for operational support. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y iprutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tuned
CIS_CHECK
setting 1.372 all review 'OL08-00-040390 OL 8 must not have the "tuned" package installed if not required for operational support. (Manual)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove -y tuned
:
CIS_COMMANDS

setting 1.373 all review 'OL08-00-040400 OL 8 must prevent nonprivileged users from executing privileged functions, including disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo semanage login -a -s sysadm_u <username>

sudo semanage login -m -s sysadm_u <username>

sudo semanage login -a -s staff_u <username>

sudo semanage login -m -s staff_u <username>

sudo  semanage login -a -s user_u <username>

sudo semanage login -m -s user_u <username>

sudo setsebool -P ssh_sysadm_login on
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
