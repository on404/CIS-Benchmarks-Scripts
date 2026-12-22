#!/usr/bin/env bash
# CIS SUSE Linux Enterprise Server 15 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_suse_linux_enterprise_server_15_stig_v1.sh                             list the settings, change nothing
#   ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='sles'; WANT_VERSION='15'
NAME='cat2_suse_linux_enterprise_server_15_stig_v1'; PRODUCT='SUSE Linux Enterprise Server 15 STIG'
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

TOTAL=102; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2 all review 'SLES-15-010010 Vendor-packaged SUSE operating system security patches and updates must be installed and up to date. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper patch
:
CIS_COMMANDS

setting 1.5 all review 'SLES-15-010040 The SUSE operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting access via SSH. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.7 all review 'SLES-15-010080 The SUSE operating system must display a banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo mkdir -p /etc/dconf/db/gdm.d
sudo touch /etc/dconf/db/gdm.d/01-banner-message
:
CIS_COMMANDS

setting 1.8 all review 'SLES-15-010090 The SUSE operating system must display the approved Standard Mandatory DoD Notice before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/gdm.d/01-banner-message
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode +x /etc/profile.d/autologout.sh
CIS_CHECK
setting 1.13 all review 'SLES-15-010130 The SUSE operating system must initiate a session lock after a 10-minute period of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo chmod +x /etc/profile.d/autologout.sh
:
CIS_COMMANDS

setting 1.16 all review 'SLES-15-010160 The SUSE operating system must implement DOD-approved encryption to protect the confidentiality of SSH remote connections. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld.service
cis_svc running firewalld.service
CIS_CHECK
setting 1.21 all review 'SLES-15-010220 The SUSE operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services as defined in the Ports, Protocols, and Services Management (PPSM) ... (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable firewalld.service

sudo systemctl start firewalld.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc stopped autofs
cis_svc disabled autofs
CIS_CHECK
setting 1.23 all review 'SLES-15-010240 The SUSE operating system must disable the file system automounter unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl stop autofs
systemctl disable autofs
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 1777 /tmp
CIS_CHECK
setting 1.27 all review 'SLES-15-010300 The sticky bit must be set on all SUSE operating system world-writable directories. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 1777 /tmp
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl net.ipv4.tcp_syncookies 1
CIS_CHECK
setting 1.28 all review 'SLES-15-010310 The SUSE operating system must be configured to use TCP syncookies. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.tcp_syncookies=1
:
CIS_COMMANDS

setting 1.29 all review 'SLES-15-010320 The SUSE operating system for all network connections associated with SSH traffic must immediately terminate at the end of the session or after 10 minutes of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.31 all review 'SLES-15-010340 The SUSE operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /var/log -perm /137 ! -name '*[bw]tmp' ! -name '*lastlog' -type f -exec chmod 640 '{}' \;
:
CIS_COMMANDS

setting 1.33 all review 'SLES-15-010351 The SUSE operating system library files must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.34 all review 'SLES-15-010352 The SUSE operating system library directories must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -perm /022 -type d -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.35 all review 'SLES-15-010353 The SUSE operating system library files must be owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.36 all review 'SLES-15-010354 The SUSE operating system library directories must be owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.37 all review 'SLES-15-010355 The SUSE operating system library files must be group-owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -group root -type f -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.38 all review 'SLES-15-010356 The SUSE operating system library directories must be group-owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.39 all review 'SLES-15-010357 The SUSE operating system must have system commands set to a mode of 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.40 all review 'SLES-15-010358 The SUSE operating system must have directories that contain system commands set to a mode of 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.41 all review 'SLES-15-010359 The SUSE operating system must have system commands owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.42 all review 'SLES-15-010360 The SUSE operating system must have directories that contain system commands owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.43 all review 'SLES-15-010361 The SUSE operating system must have system commands group-owned by root or a system account. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.44 all review 'SLES-15-010362 The SUSE operating system must have directories that contain system commands group-owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld.service
cis_svc running firewalld.service
CIS_CHECK
setting 1.45 all review 'SLES-15-010370 The SUSE operating system must have a firewall system installed to immediately disconnect or disable remote access to the whole operating system. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable firewalld.service

sudo systemctl start firewalld.service
:
CIS_COMMANDS

setting 1.48 all review 'SLES-15-010390 SUSE operating system AppArmor tool must be configured to control whitelisted applications and user home directory access control. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo zypper in pam_apparmor

sudo systemctl enable apparmor.service

sudo systemctl start apparmor.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present mailx
CIS_CHECK
setting 1.51 all review 'SLES-15-010418 The SUSE operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper install -y mailx
:
CIS_COMMANDS

setting 1.52 all review 'SLES-15-010419 The SUSE operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo zipper in aide

sudo aide -i

sudo mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db

sudo aide --check
:
CIS_COMMANDS

setting 1.53 all review 'SLES-15-010420 Advanced Intrusion Detection Environment (AIDE) must verify the baseline SUSE operating system configuration at least weekly. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo zypper in aide
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pam_pkcs11
cis_pkg present mozilla-nss
cis_pkg present mozilla-nss-tools
cis_pkg present pcsc-ccid
cis_pkg present pcsc-lite
cis_pkg present pcsc-tools
cis_pkg present opensc
cis_pkg present coolkey
CIS_CHECK
setting 1.56 all review 'SLES-15-010460 The SUSE operating system must have the packages required for multifactor authentication to be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zypper install -y pam_pkcs11
zypper install -y mozilla-nss
zypper install -y mozilla-nss-tools
zypper install -y pcsc-ccid
zypper install -y pcsc-lite
zypper install -y pcsc-tools
zypper install -y opensc
zypper install -y coolkey
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.kptr_restrict 1
CIS_CHECK
setting 1.63 all review 'SLES-15-010540 The SUSE operating system must implement kptr-restrict to prevent the leaking of internal kernel addresses. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w kernel.kptr_restrict=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.randomize_va_space 2
CIS_CHECK
setting 1.64 all review 'SLES-15-010550 Address space layout randomization (ASLR) must be implemented by the SUSE operating system to protect memory from unauthorized code execution. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.73 all review 'SLES-15-020050 The SUSE operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity after password expiration. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.78 all review 'SLES-15-020091 The SUSE operating system must not have unnecessary account capabilities. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo usermod --shell /sbin/nologin nobody
:
CIS_COMMANDS

setting 1.84 all review 'SLES-15-020104 The SUSE operating system must not be configured to bypass password requirements for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo vi /etc/pam.d/sudo
:
CIS_COMMANDS

setting 1.103 all review 'SLES-15-030000 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.104 all review 'SLES-15-030010 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.105 all review 'SLES-15-030020 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.106 all review 'SLES-15-030030 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.107 all review 'SLES-15-030040 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled auditd.service
cis_svc running auditd.service
CIS_CHECK
setting 1.108 all review 'SLES-15-030050 SUSE operating system audit records must contain information to establish what type of events occurred, the source of events, where events occurred, and the outcome of events. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd.service
sudo systemctl start auditd.service
:
CIS_COMMANDS

setting 1.110 all review 'SLES-15-030070 The SUSE operating system must generate audit records for all uses of the passwd command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.114 all review 'SLES-15-030110 The SUSE operating system must generate audit records for all uses of the unix_chkpwd or unix2_chkpwd commands. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.115 all review 'SLES-15-030120 The SUSE operating system must generate audit records for all uses of the chage command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.116 all review 'SLES-15-030130 The SUSE operating system must generate audit records for all uses of the crontab command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.117 all review 'SLES-15-030140 The SUSE operating system must audit all uses of the sudoers file and all files in the /etc/sudoers.d/ directory. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.118 all review 'SLES-15-030150 The SUSE operating system must generate audit records for all uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.119 all review 'SLES-15-030190 The SUSE operating system must generate audit records for all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.120 all review 'SLES-15-030250 The SUSE operating system must generate audit records for all uses of the chown, fchown, fchownat, and lchown system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.121 all review 'SLES-15-030290 The SUSE operating system must generate audit records for all uses of the chmod, fchmod, and fchmodat system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.122 all review 'SLES-15-030330 The SUSE operating system must generate audit records for all uses of the sudoedit command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.127 all review 'SLES-15-030380 The SUSE operating system must generate audit records for all uses of the insmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.128 all review 'SLES-15-030390 The SUSE operating system must generate audit records for all uses of the rmmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.129 all review 'SLES-15-030400 The SUSE operating system must generate audit records for all uses of the modprobe command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.130 all review 'SLES-15-030410 The SUSE operating system must generate audit records for all uses of the kmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.131 all review 'SLES-15-030420 The SUSE operating system must generate audit records for all uses of the chmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.132 all review 'SLES-15-030430 The SUSE operating system must generate audit records for all uses of the setfacl command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.133 all review 'SLES-15-030440 The SUSE operating system must generate audit records for all uses of the chacl command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.134 all review 'SLES-15-030450 The SUSE operating system must generate audit records for all uses of the chcon command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.135 all review 'SLES-15-030460 The SUSE operating system must generate audit records for all uses of the rm command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.136 all review 'SLES-15-030470 The SUSE operating system must generate audit records for all modifications to the tallylog file must generate an audit record. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.137 all review 'SLES-15-030480 The SUSE operating system must generate audit records for all modifications to the lastlog file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.138 all review 'SLES-15-030490 The SUSE operating system must generate audit records for all uses of the passmass command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.139 all review 'SLES-15-030500 The SUSE operating system must generate audit records for all uses of the usermod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.140 all review 'SLES-15-030510 The SUSE operating system must generate audit records for all uses of the pam_timestamp_check command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.141 all review 'SLES-15-030520 The SUSE operating system must generate audit records for all uses of the delete_module system call. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.142 all review 'SLES-15-030530 The SUSE operating system must generate audit records for all uses of the init_module and finit_module system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.143 all review 'SLES-15-030550 The SUSE operating system must generate audit records for all uses of the su command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.150 all review 'SLES-15-030630 The SUSE operating system file integrity tool must be configured to protect the integrity of the audit tools. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
audit tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+selinux+xattrs+sha512 /usr/sbin/aureport p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/audispd p+i+n+u+g+s+b+acl+selinux+xattrs+sha512 /usr/sbin/augenrules p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
:
CIS_COMMANDS

setting 1.152 all review 'SLES-15-030650 The SUSE operating system must have the auditing package installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper in audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audit-audispd-plugins
CIS_CHECK
setting 1.153 all review 'SLES-15-030670 The audit-audispd-plugins must be installed on the SUSE operating system. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper install -y audit-audispd-plugins
:
CIS_COMMANDS

setting 1.158 all review 'SLES-15-030760 The SUSE operating system must generate audit records for the /run/utmp file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.159 all review 'SLES-15-030740 The SUSE operating system must generate audit records for all uses of the unlink, unlinkat, rename, renameat, and rmdir system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.160 all review 'SLES-15-030770 The SUSE operating system must generate audit records for the /var/log/wtmp file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.161 all review 'SLES-15-030780 The SUSE operating system must generate audit records for the /var/log/btmp file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.165 all review 'SLES-15-030820 The SUSE operating system must not disable syscall auditing. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.175 all review 'SLES-15-040070 All SUSE operating system local interactive users must have a home directory assigned in the /etc/passwd file. (Manual)' 'CIS marks it as Manual; it uses an example user name; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo usermod -d /home/smithj smithj
:
CIS_COMMANDS

setting 1.176 all review 'SLES-15-040080 All SUSE operating system local interactive user home directories defined in the /etc/passwd file must exist. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo mkdir /home/smithj
sudo chown smithj /home/smithj
sudo chgrp users /home/smithj
sudo chmod 0750 /home/smithj
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /home/smithj
CIS_CHECK
setting 1.177 all review 'SLES-15-040090 All SUSE operating system local interactive user home directories must have mode 0750 or less permissive. (Manual)' 'CIS marks it as Manual; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /home/smithj
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' users /home/smithj
CIS_CHECK
setting 1.178 all review 'SLES-15-040100 All SUSE operating system local interactive user home directories must be group-owned by the home directory owner'\''s primary group. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chgrp users /home/smithj
:
CIS_COMMANDS

setting 1.179 all review 'SLES-15-040110 All SUSE operating system local initialization files must have mode 0740 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chmod 0740 /home/smithj/.<INIT_FILE>
:
CIS_COMMANDS

setting 1.181 all review 'SLES-15-040130 All SUSE operating system local initialization files must not execute world-writable programs. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 <file>
:
CIS_COMMANDS

setting 1.186 all review 'SLES-15-040180 All SUSE operating system world-writable directories must be group-owned by root, sys, bin, or an application group. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root <directory>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled kdump.service
CIS_CHECK
setting 1.187 all review 'SLES-15-040190 SUSE operating system kernel core dumps must be disabled unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.192 all review 'SLES-15-040240 The SUSE operating system SSH daemon public host key files must have mode 0644 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/ssh/ssh_host*key.pub
:
CIS_COMMANDS

setting 1.193 all review 'SLES-15-040250 The SUSE operating system SSH daemon private host key files must have mode 0640 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/ssh/ssh_host*key
:
CIS_COMMANDS

setting 1.196 all review 'SLES-15-040300 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.accept_source_route=0

sudo sh -c 'echo "net.ipv4.conf.all.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.197 all review 'SLES-15-040310 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_source_route=0

sudo sh -c 'echo "net.ipv6.conf.all.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.198 all review 'SLES-15-040320 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.accept_source_route=0

sudo sh -c 'echo "net.ipv4.conf.default.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.199 all review 'SLES-15-040321 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_source_route=0

sudo sh -c 'echo "net.ipv6.conf.default.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.200 all review 'SLES-15-040330 The SUSE operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.accept_redirects=0

sudo sh -c 'echo "net.ipv4.conf.all.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.201 all review 'SLES-15-040340 The SUSE operating system must not allow interfaces to accept Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.accept_redirects=0

sudo sh -c 'echo "net.ipv4.conf.default.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.202 all review 'SLES-15-040341 The SUSE operating system must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_redirects=0

sudo sh -c 'echo "net.ipv6.conf.all.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.203 all review 'SLES-15-040350 The SUSE operating system must not allow interfaces to accept Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_redirects=0

sudo sh -c 'echo "net.ipv6.conf.default.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.204 all review 'SLES-15-040360 The SUSE operating system must not allow interfaces to send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.send_redirects=0

sudo sh -c 'echo "net.ipv4.conf.default.send_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.205 all review 'SLES-15-040370 The SUSE operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.send_redirects=0

sudo sh -c 'echo "net.ipv4.conf.all.send_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.206 all review 'SLES-15-040380 The SUSE operating system must not be performing Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.ip_forward=0

sudo sh -c 'echo "net.ipv4.ip_forward=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.207 all review 'SLES-15-040381 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.forwarding=0

sudo sh -c 'echo "net.ipv6.conf.all.forwarding=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.208 all review 'SLES-15-040382 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding by default unless the system is a router. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.forwarding=0

sudo sh -c 'echo "net.ipv6.conf.default.forwarding=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.210 all review 'SLES-15-040400 All SUSE operating system files and directories must have a valid owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown <user> <file>
:
CIS_COMMANDS

setting 1.211 all review 'SLES-15-040410 All SUSE operating system files and directories must have a valid group owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp <group> <file>
:
CIS_COMMANDS

setting 1.215 all review 'SLES-15-040450 The SUSE operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd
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
