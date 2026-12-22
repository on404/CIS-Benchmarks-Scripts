#!/usr/bin/env bash
# CIS Solaris 11 SPARC STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_solaris_11_sparc_stig_v1.sh                             list the settings, change nothing
#   ./cat2_solaris_11_sparc_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_solaris_11_sparc_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_solaris_11_sparc_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_solaris_11_sparc_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_solaris_11_sparc_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_solaris_11_sparc_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='SunOS'; WANT_ID=''; WANT_VERSION=''
NAME='cat2_solaris_11_sparc_stig_v1'; PRODUCT='Solaris 11 SPARC STIG'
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

setting 1.1 all review 'SOL-11.1-010040 The audit system must produce records containing sufficient information to establish the identity of any user/subject associated with the event. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.2 all review 'SOL-11.1-010060 The audit system must support an audit reduction capability. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.3 all review 'SOL-11.1-010070 The audit system records must be able to be used by a report generation capability. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.4 all review 'SOL-11.1-010080 The operating system must provide the capability to automatically process audit records for events of interest based upon selectable, event criteria. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.5 all review 'SOL-11.1-010100 The audit records must provide data for all auditable events defined at the organizational level for the organization-defined information system components. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.6 all review 'SOL-11.1-010120 The operating system must generate audit records for the selected list of auditable events as defined in DoD list of events. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.7 all review 'SOL-11.1-010130 The operating system must support the capability to compile audit records from multiple components within the system into a system-wide (logical or physical) audit trail that is time-correlated to ... (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.8 all review 'SOL-11.1-010140 Audit records must include what type of events occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.9 all review 'SOL-11.1-010150 Audit records must include when (date and time) the events occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.10 all review 'SOL-11.1-010160 Audit records must include where the events occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.11 all review 'SOL-11.1-010170 Audit records must include the sources of the events that occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.12 all review 'SOL-11.1-010180 Audit records must include the outcome (success or failure) of the events that occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.13 all review 'SOL-11.1-010220 The audit system must be configured to audit file deletions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.14 all review 'SOL-11.1-010230 The audit system must be configured to audit account creation. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.15 all review 'SOL-11.1-010250 The audit system must be configured to audit account modification. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.16 all review 'SOL-11.1-010260 The operating system must automatically audit account disabling actions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.17 all review 'SOL-11.1-010270 The operating system must automatically audit account termination. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.18 all review 'SOL-11.1-010290 The operating system must ensure unauthorized, security-relevant configuration changes detected are tracked. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.19 all review 'SOL-11.1-010300 The audit system must be configured to audit all administrative, privileged, and security actions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.21 all review 'SOL-11.1-010320 The audit system must be configured to audit all discretionary access control permission modifications. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.22 all review 'SOL-11.1-010330 The audit system must be configured to audit the loading and unloading of dynamic kernel modules. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.26 all review 'SOL-11.1-010370 The audit system must alert the SA when the audit storage volume approaches its capacity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
zonename

pfedit /etc/mail/aliases

newaliases
:
CIS_COMMANDS

setting 1.29 all review 'SOL-11.1-010400 The operating system must allocate audit record storage capacity. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -getplugin audit_binfile
Plugin: audit_binfile (active)

pfexec auditconfig -setplugin audit_binfile p_minfree=2

pfexec audit -s

pfexec zfs set compression=on [poolname/filesystemname]

pfexec zfs set quota=XXG [poolname/filesystemname]

pfexec zfs set reservation=XXG [poolname/filesystemname]
:
CIS_COMMANDS

setting 1.31 all review 'SOL-11.1-010420 The operating system must shut down by default upon audit failure (unless availability is an overriding concern). (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setpolicy +ahlt
pfexec auditconfig -setpolicy -cnt
:
CIS_COMMANDS

setting 1.32 all review 'SOL-11.1-010440 The operating system must protect audit information from unauthorized access. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -getplugin audit_binfile|

chown root [directory]
chgrp root [directory]
chmod 750 [directory]
:
CIS_COMMANDS

setting 1.33 all review 'SOL-11.1-020010 The System packages must be up to date with the most recent vendor updates and security fixes. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg publisher

pfexec pkg update
:
CIS_COMMANDS

setting 1.34 all review 'SOL-11.1-020020 The system must verify that package updates are digitally signed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify
:
CIS_COMMANDS

setting 1.35 all review 'SOL-11.1-020030 The operating system must protect audit tools from unauthorized access. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.36 all review 'SOL-11.1-020040 The operating system must protect audit tools from unauthorized modification. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.37 all review 'SOL-11.1-020050 The operating system must protect audit tools from unauthorized deletion. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.39 all review 'SOL-11.1-020080 System packages must be configured with the vendor-provided files, permissions, and ownerships. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.40 all review 'SOL-11.1-020100 The legacy remote network access utilities daemons must not be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall service/network/legacy-remote-utilities
:
CIS_COMMANDS

setting 1.47 all review 'SOL-11.1-020170 The rpcbind service must be configured for local only services unless organizationally defined. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
svccfg -s network/rpc/bind setprop config/local_only=true```
:
CIS_COMMANDS

setting 1.48 all review 'SOL-11.1-020180 The VNC server package must not be installed unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall x11/server/xvnc
:
CIS_COMMANDS

setting 1.49 all review 'SOL-11.1-020190 The operating system must employ automated mechanisms, per organization-defined frequency, to detect the addition of unauthorized components/devices into the operating system. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall [package name]
:
CIS_COMMANDS

setting 1.50 all review 'SOL-11.1-020220 The operating system must be configured to provide essential capabilities. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg list

pfexec pkg uninstall [ package name]
:
CIS_COMMANDS

setting 1.51 all review 'SOL-11.1-020230 The operating system must employ automated mechanisms to prevent program execution in accordance with the organization-defined specifications. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg list

pfexec pkg uninstall [ package name]
:
CIS_COMMANDS

setting 1.52 all review 'SOL-11.1-020300 All run control scripts must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod go-w <startupfile>
:
CIS_COMMANDS

setting 1.53 all review 'SOL-11.1-020310 All run control scripts must have no extended ACLs. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod A- [run control script with extended ACL]
:
CIS_COMMANDS

setting 1.57 all review 'SOL-11.1-020350 Run control scripts must not execute world writable programs or scripts. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod o-w <program or script executed from run control script>
:
CIS_COMMANDS

setting 1.58 all review 'SOL-11.1-020360 All system start-up files must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root <run control script>
:
CIS_COMMANDS

setting 1.59 all review 'SOL-11.1-020370 All system start-up files must be group-owned by root, sys, or bin. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root <run control script>
:
CIS_COMMANDS

setting 1.60 all review 'SOL-11.1-020380 System start-up files must only execute programs owned by a privileged UID or an application. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root <executed file>
:
CIS_COMMANDS

setting 1.62 all review 'SOL-11.1-020510 All .Xauthority files must have mode 0600 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod 0600 .Xauthority
:
CIS_COMMANDS

setting 1.63 all review 'SOL-11.1-020520 The .Xauthority files must not have extended ACLs. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod A- .Xauthority
:
CIS_COMMANDS

setting 1.66 all review 'SOL-11.1-020550 The .Xauthority utility must only permit access to authorized hosts. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
xauth remove <display name>
:
CIS_COMMANDS

setting 1.68 all review 'SOL-11.1-030010 The graphical login service provides the capability of logging into the system using an X-Windows type interface from the console (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec svccfg -s svc:/application/x11/x11-server setprop options/tcp_listen=false
:
CIS_COMMANDS

setting 1.71 all review 'SOL-11.1-030050 TCP Wrappers must be enabled and configured per site policy to only allow access by approved hosts and services. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
echo "ALL: [net]/[mask], [net]/[mask], ..." > /etc/hosts.allow

echo "ALL: ALL" >/etc/hosts.deny

inetadm -M tcp_wrappers=TRUE
:
CIS_COMMANDS

setting 1.72 all review 'SOL-11.1-030060 The operating system must disable information system functionality that provides the capability for automatic execution of code on mobile devices without user direction. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec svcadm disable svc:/system/filesystem/rmvolmgr:default
:
CIS_COMMANDS

setting 1.73 all review 'SOL-11.1-040010 User passwords must be changed at least every 60 days. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfexec passwd -x 56 [username]
pfedit /etc/default/passwd

pfexec passwd -x 60 [username]
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.75 all review 'SOL-11.1-040030 The operating system must enforce minimum password lifetime restrictions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd file.

passwd -n [number of days] [accountname]

pfedit /etc/default/passwd file.

passwd -n [number of days] [accountname]
:
CIS_COMMANDS

setting 1.76 all review 'SOL-11.1-040040 User passwords must be at least 15 characters in length. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.77 all review 'SOL-11.1-040060 The system must require at least eight characters be changed between the old and new passwords during a password change. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.78 all review 'SOL-11.1-040070 The system must require passwords to contain at least one uppercase alphabetic character. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.79 all review 'SOL-11.1-040080 The operating system must enforce password complexity requiring that at least one lowercase character is used. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.80 all review 'SOL-11.1-040090 The system must require passwords to contain at least one numeric character. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.81 all review 'SOL-11.1-040100 The system must require passwords to contain at least one special character. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd a
:
CIS_COMMANDS

setting 1.83 all review 'SOL-11.1-040120 The system must not have accounts configured with blank or null passwords. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd [username]
:
CIS_COMMANDS

setting 1.84 all review 'SOL-11.1-040130 Systems must employ cryptographic hashes for passwords using the SHA-2 family of algorithms or FIPS 140-2 approved successors. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit /etc/security/policy.conf
:
CIS_COMMANDS

setting 1.85 all review 'SOL-11.1-040140 The system must disable accounts after three consecutive unsuccessful login attempts. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/login

usermod -K lock_after_retries=yes [username]
:
CIS_COMMANDS

setting 1.86 all review 'SOL-11.1-040160 The delay between login prompts following a failed login attempt must be at least 4 seconds. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit the /etc/default/login
:
CIS_COMMANDS

setting 1.87 all review 'SOL-11.1-040170 The system must require users to re-authenticate to unlock a graphical desktop environment. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
pfedit /usr/share/X11/app-defaults/XScreenSaver

pfedit $HOME/.xscreensaver
:
CIS_COMMANDS

setting 1.88 all review 'SOL-11.1-040180 Graphical desktop environments provided by the system must automatically lock after 15 minutes of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
pfedit /usr/share/X11/app-defaults/XScreenSaver

pfedit $HOME/.xscreensaver
:
CIS_COMMANDS

setting 1.89 all review 'SOL-11.1-040190 The system must prevent the use of dictionary words for passwords. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd

mkpwdict -s /usr/share/lib/dict/words
:
CIS_COMMANDS

setting 1.90 all review 'SOL-11.1-040200 The system must restrict the ability of users to assume excessive privileges to members of a defined group and prevent unauthorized users from accessing administrative tools. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -K type=role root

usermod -R +root [username]

usermod -R -root [username]
:
CIS_COMMANDS

setting 1.91 all review 'SOL-11.1-040230 The operating system must require individuals to be authenticated with an individual authenticator prior to using a group authenticator. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -K type=role root

usermod -R +root [username]

usermod -R -root [username]
:
CIS_COMMANDS

setting 1.92 all review 'SOL-11.1-040250 The default umask for system and users must be 077. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/login

UMASK=077
pfedit [user initialization file]
:
CIS_COMMANDS

setting 1.95 all review 'SOL-11.1-040280 User accounts must be locked after 35 days of inactivity. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 35

usermod -f 35 [username]

rolemod -f 35 [name]
:
CIS_COMMANDS

setting 1.96 all review 'SOL-11.1-040310 Login services for serial ports must be disabled. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec svcadm disable svc:/system/console-login:terma
pfexec svcadm disable svc:/system/console-login:termb
:
CIS_COMMANDS

setting 1.97 all review 'SOL-11.1-040315 Access to a domain console via telnet must be restricted to the local host. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
virtinfo
Domain role: LDoms control I/O service root
The current domain is the control domain, which is also an I/O domain, the service domain, and a root I/O domain.

roleadd -A solaris.vntsd.consoles [role-name]
passwd [role-name]

usermod -R [role-name] [username]
:
CIS_COMMANDS

setting 1.98 all review 'SOL-11.1-040316 Access to a logical domain console must be restricted to authorized users. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
virtinfo
Domain role: LDoms control I/O service root
The current domain is the control domain, which is also an I/O domain, the service domain, and a root I/O domain.

svccfg -s vntsd setprop vntsd/authorization = true

svcadm restart vntsd
:
CIS_COMMANDS

setting 1.99 all review 'SOL-11.1-040320 The nobody access for RPC encryption key storage service must be disabled. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pkg list solaris/legacy/security/rpc-authdes

pkg list: no packages matching 'solaris/legacy/security/rpc-authdes' installed

pfedit /etc/default/keyserv
:
CIS_COMMANDS

setting 1.100 all review 'SOL-11.1-040330 X11 forwarding for SSH must be disabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.101 all review 'SOL-11.1-040331 The sshd server must bind the X11 forwarding server to the loopback address. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
vi /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.103 all review 'SOL-11.1-040350 The rhost-based authentication for SSH must be disabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.104 all review 'SOL-11.1-040360 Direct root account login must not be permitted for SSH access. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.107 all review 'SOL-11.1-040390 Host-based authentication for login-based services must be disabled. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
ls -l /etc/pam.d

grep pam_rhosts_auth.so.1 [filename] || true

pfedit [filename]
:
CIS_COMMANDS

setting 1.108 all review 'SOL-11.1-040400 The use of FTP must be restricted. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pkg list service/network/ftp

pkg list: no packages matching 'service/network/ftp' installed

for user in `logins -s | awk '{ print $1 }'` \
aiuser noaccess nobody nobody4; do
$(echo $user >> /etc/ftpd/ftpusers)
done
sort -u /etc/ftpd/ftpusers > /etc/ftpd/ftpusers.temp
mv /etc/ftpd/ftpusers.temp /etc/ftpd/ftpusers
:
CIS_COMMANDS

setting 1.110 all review 'SOL-11.1-040420 Unauthorized use of the at or cron capabilities must not be permitted. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
mv /etc/cron.d/cron.deny /etc/cron.d/cron.deny.temp
mv /etc/cron.d/at.deny /etc/cron.d/at.deny.temp

echo root > /etc/cron.d/cron.allow
cp /dev/null /etc/cron.d/at.allow
chown root:root /etc/cron.d/cron.allow /etc/cron.d/at.allow
chmod 400 /etc/cron.d/cron.allow /etc/cron.d/at.allow
:
CIS_COMMANDS

setting 1.111 all review 'SOL-11.1-040430 Logins to the root account must be restricted to the system console only. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/login
:
CIS_COMMANDS

setting 1.116 all review 'SOL-11.1-040490 The operating system must prevent remote devices that have established a non-remote connection with the system from communicating outside of the communication path with resources in external networks. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
profiles -p RestrictOutbound
profiles:RestrictOutbound> set desc="Restrict Outbound Connections" profiles:RestrictOutbound> set limitpriv=zone,!net_access profiles:RestrictOutbound> exit

usermod -P +RestrictOutbound [username]
:
CIS_COMMANDS

setting 1.122 all review 'SOL-11.1-050050 The system must not respond to broadcast ICMP echo requests. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _respond_to_echo_broadcast=0 ip
:
CIS_COMMANDS

setting 1.125 all review 'SOL-11.1-050080 The system must set strict multihoming. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _strict_dst_multihoming=1 ipv4
pfexec ipadm set-prop -p _strict_dst_multihoming=1 ipv6
:
CIS_COMMANDS

setting 1.128 all review 'SOL-11.1-050110 The system must set maximum number of half-open TCP connections to 4096. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _conn_req_max_q0=4096 tcp
:
CIS_COMMANDS

setting 1.130 all review 'SOL-11.1-050130 The system must disable network routing unless required. (Manual)' 'CIS marks it as Manual; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
pfexec routeadm -d ipv4-forwarding -d ipv4-routing
pfexec routeadm -d ipv6-forwarding -d ipv6-routing

pfexec routeadm -u
:
CIS_COMMANDS

setting 1.132 all review 'SOL-11.1-050240 The boundary protection system (firewall) must be configured to deny network traffic by default and must allow network traffic by exception (i.e., deny all, permit by exception). (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
pfedit /etc/ipf/ipf.conf.

# Do not allow all outbound traffic, keep state, and log
block out log all keep state keep frags
# Block and log everything else that comes in
block in log all
block in log from any to 255.255.255.255
block in log from any to 127.0.0.1/32

svcadm enable ipfilter

ipf -Fa -f /etc/ipf/ipf.conf

pfedit /etc/firewall/pf.conf.

# Block and log all traffic on all interfaces in either direction from anywhere to anywhere
block log all

# Drop traffic and log it to a fllog interface for more detailed inspection or analysis using tools like tcpdump
block drop log (to pflog0) all

svcadm enable firewall:default

svcadm enable firewall/pflog:default
:
CIS_COMMANDS

setting 1.138 all review 'SOL-11.1-050460 The operating system must terminate all sessions and network connections when nonlocal maintenance is completed. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.139 all review 'SOL-11.1-050470 The operating system must prevent internal users from sending out packets which attempt to manipulate or spoof invalid IP addresses. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec dladm set-linkprop -p protection=restricted,ip-nospoof,dhcp-nospoof [interface name]

pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,dhcp-nospoof [interface name]

pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,dhcp-nospoof [interface name]

pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,ip-nospoof,dhcp-nospoof [interface name]
:
CIS_COMMANDS

setting 1.141 all review 'SOL-11.1-060010 The operating system must use mechanisms for authentication to a cryptographic module meeting the requirements of applicable federal laws, Executive orders, directives, policies, regulations, ... (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec cryptoadm enable fips-140
:
CIS_COMMANDS

setting 1.142 all review 'SOL-11.1-060060 The operating system must employ FIPS-validate or NSA-approved cryptography to implement digital signatures. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec cryptoadm enable fips-140
:
CIS_COMMANDS

setting 1.143 all review 'SOL-11.1-060070 The operating system must protect the integrity of transmitted information. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
svcadm enable svc:/network/ssh
:
CIS_COMMANDS

setting 1.144 all review 'SOL-11.1-060080 The operating system must employ cryptographic mechanisms to recognize changes to information during transmission unless otherwise protected by alternative physical measures. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
svcadm enable svc:/network/ssh
:
CIS_COMMANDS

setting 1.149 all review 'SOL-11.1-060130 The operating system must implement DoD-approved encryption to protect the confidentiality of remote access sessions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.150 all review 'SOL-11.1-060140 The operating system must use cryptographic mechanisms to protect and restrict access to information on portable digital media. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

rmformat

pfexec zpool create -O encryption=on [poolname] c8t0d0p0

pfexec export [poolname]

pfexec import [poolname]
:
CIS_COMMANDS

setting 1.155 all review 'SOL-11.1-060190 The operating system must protect the integrity of transmitted information. (Manual)' 'CIS marks it as Manual; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
svcadm enable svc:/network/ipsec/policy:default
:
CIS_COMMANDS

setting 1.156 all review 'SOL-11.1-070010 The sticky bit must be set on all world writable directories. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod +t [directory name]
:
CIS_COMMANDS

setting 1.157 all review 'SOL-11.1-070020 Permissions on user home directories must be 750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 [directory name]
:
CIS_COMMANDS

setting 1.158 all review 'SOL-11.1-070030 Permissions on user . (hidden) files must be 750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 [file name]
:
CIS_COMMANDS

setting 1.159 all review 'SOL-11.1-070040 Permissions on user .netrc files must be 750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 [file name]
:
CIS_COMMANDS

setting 1.164 all review 'SOL-11.1-070090 All home directories must be owned by the respective user assigned to it in /etc/passwd. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown [user] [home directory]
:
CIS_COMMANDS

setting 1.172 all review 'SOL-11.1-070170 The system must not allow users to configure .forward files. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec rm [filename]
:
CIS_COMMANDS

setting 1.173 all review 'SOL-11.1-070180 World-writable files must not exist. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec chmod o-w [filename]
:
CIS_COMMANDS

setting 1.179 all review 'SOL-11.1-070250 The operating system must protect the audit records resulting from non-local accesses to privileged accounts and the execution of privileged functions. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
pfexec auditconfig -getplugin audit_binfile
Plugin: audit_binfile (active)
Attributes: p_dir=/var/audit;p_fsize=4M;p_minfree=1

chmod 640 /var/share/audit/*
chmod 750 /var/share/audit
:
CIS_COMMANDS

setting 1.180 all review 'SOL-11.1-070260 The operator must document all file system objects that have non-standard access control list settings. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod A- [filename]

getfacl [filename]

setfacl -d [ACL] [filename]
:
CIS_COMMANDS

setting 1.182 all review 'SOL-11.1-080020 The system must implement non-executable program stacks. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
uname -v

pfexec sxadm enable nxstack

zonename

pfedit /etc/system
:
CIS_COMMANDS

setting 1.184 all review 'SOL-11.1-080040 Process core dumps must be disabled unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
coreadm -d global
coreadm -d process
coreadm -d global-setid
coreadm -d proc-setid
coreadm -e log
:
CIS_COMMANDS

setting 1.185 all review 'SOL-11.1-080045 The system must be configured to store any process core dumps in a specific, centralized directory. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
coreadm -g /var/share/cores/core.%f.%p
:
CIS_COMMANDS

setting 1.186 all review 'SOL-11.1-080050 The centralized process core dump data directory must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [core file directory]
:
CIS_COMMANDS

setting 1.188 all review 'SOL-11.1-080070 The centralized process core dump data directory must have mode 0700 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0700 [core file directory]
:
CIS_COMMANDS

setting 1.189 all review 'SOL-11.1-080080 Kernel core dumps must be disabled unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

dumpadm -n
:
CIS_COMMANDS

setting 1.190 all review 'SOL-11.1-080090 The kernel core dump data directory must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

dumpadm | grep directory

chown root [savecore directory]
:
CIS_COMMANDS

setting 1.191 all review 'SOL-11.1-080100 The kernel core dump data directory must be group-owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

dumpadm | grep directory

chgrp root [kernel core dump data directory]
:
CIS_COMMANDS

setting 1.192 all review 'SOL-11.1-080110 The kernel core dump data directory must have mode 0700 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

dumpadm | grep directory

chmod 0700 [savecore directory]
:
CIS_COMMANDS

setting 1.194 all review 'SOL-11.1-080150 The operating system must implement transaction recovery for transaction-based systems. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfedit /etc/vfstab
:
CIS_COMMANDS

setting 1.196 all review 'SOL-11.1-090010 A file integrity baseline must be created, maintained, and reviewed at least weekly to determine if unauthorized changes have been made to important system files located in the root file system. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
mkdir /var/adm/log/bartlogs
chmod 700 /var/adm/log/bartlogs

bart create > /var/adm/log/bartlogs/[baseline manifest filename]
:
CIS_COMMANDS

setting 1.197 all review 'SOL-11.1-090020 The operating system must synchronize internal information system clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers or a time ... (Manual)' 'CIS marks it as Manual; a file has to be edited' <<'CIS_COMMANDS'
set -e
zonename

svcadm disable ntp

cp /etc/inet/ntp.client /etc/inet/ntp.conf
pfedit /etc/inet/ntp.conf

svcadm enable ntp
:
CIS_COMMANDS

setting 1.198 all review 'SOL-11.1-090030 Direct logins must not be permitted to shared, default, application, or utility accounts. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename
:
CIS_COMMANDS

setting 1.207 all review 'SOL-11.1-090220 The operating system must back up audit records at least every seven days onto a different system or system component than the system or component being audited. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename
:
CIS_COMMANDS

setting 1.211 all review 'SOL-11.1-090280 The operating system must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial of service attacks. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
uname -a

pfexec dladm set-linkprop -p en_1000fdx_cap=1 net0

dladm show-linkprop net0 | egrep "LINK|en_" | sort|uniq
LINK     PROPERTY        PERM VALUE        EFFECTIVE    DEFAULT   POSSIBLE net0     en_1000fdx_cap  rw   1            1            1         1,0
net0     en_1000hdx_cap  r-   0            0            0         1,0
net0     en_100fdx_cap   rw   1            1            1         1,0
net0     en_100hdx_cap   rw   1            1            1         1,0
net0     en_10fdx_cap    rw   1            1            1         1,0
net0     en_10gfdx_cap   --   --           --           0         1,0
net0     en_10hdx_cap    rw   1            1            1         1,0

pfexec dladm set-linkprop -p speed-duplex=1g-f,100m-f net0

dladm show-linkprop -p speed-duplex net0
LINK     PROPERTY        PERM VALUE        EFFECTIVE    DEFAULT   POSSIBLE net0     speed-duplex    rw   1g-f,100m-f  1g-f,100m-f  1g-f,     1g-f,100m-f,
                                                        100m-f,   100m-h,10m-f,
                                                        100m-h,   10m-h
                                                        10m-f,
                                                        10m-h
:
CIS_COMMANDS

setting 1.214 all review 'SOL-11.1-100030 The systems physical devices must not be assigned to non-global zones. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec zonecfg -z [zone] delete device [device]
:
CIS_COMMANDS

setting 1.217 all review 'SOL-11.1-120410 The operating system must monitor for unauthorized connections of mobile devices to organizational information systems. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
zonename

uname -v

pfedit /etc/system

pfedit /etc/system.d/USB:MassStorage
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
