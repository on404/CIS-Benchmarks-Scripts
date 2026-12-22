#!/usr/bin/env bash
# CIS Red Hat Enterprise Linux 9 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_red_hat_enterprise_linux_9_stig_v1.sh                             list the settings, change nothing
#   ./cat2_red_hat_enterprise_linux_9_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_red_hat_enterprise_linux_9_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_red_hat_enterprise_linux_9_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_red_hat_enterprise_linux_9_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_red_hat_enterprise_linux_9_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_red_hat_enterprise_linux_9_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='rhel'; WANT_VERSION='9'
NAME='cat2_red_hat_enterprise_linux_9_stig_v1'; PRODUCT='Red Hat Enterprise Linux 9 STIG'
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

TOTAL=283; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'RHEL-09-171011 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.3 all review 'RHEL-09-211015 RHEL 9 vendor packaged system security patches and updates must be installed and up to date. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo dnf update
:
CIS_COMMANDS

setting 1.5 all review 'RHEL-09-211030 The graphical display manager must not be the default target on RHEL 9 unless approved. (Automated)' 'it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
sudo systemctl set-default multi-user.target
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled systemd-journald
cis_svc running systemd-journald
CIS_CHECK
setting 1.7 all ready 'RHEL-09-211040 RHEL 9 systemd-journald service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now systemd-journald
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled debug-shell.service
cis_svc stopped debug-shell.service
cis_svc masked debug-shell.service
cis_svc stopped debug-shell.service
CIS_CHECK
setting 1.10 all ready 'RHEL-09-211055 RHEL 9 debug-shell systemd service must be disabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now debug-shell.service
sudo systemctl mask --now debug-shell.service
:
CIS_COMMANDS

setting 1.11 all review 'RHEL-09-212010 RHEL 9 must require a boot loader superuser password. (Automated)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-setpassword
Enter password:
Confirm password:
:
CIS_COMMANDS

setting 1.12 all review 'RHEL-09-212015 RHEL 9 must disable the ability of systemd to spawn an interactive boot process. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /boot/grub2/grub.cfg
CIS_CHECK
setting 1.14 all review 'RHEL-09-212025 RHEL 9 /boot/grub2/grub.cfg file must be group-owned by root. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /boot/grub2/grub.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /boot/grub2/grub.cfg
CIS_CHECK
setting 1.15 all review 'RHEL-09-212030 RHEL 9 /boot/grub2/grub.cfg file must be owned by root. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown root /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.16 all review 'RHEL-09-212035 RHEL 9 must disable virtual system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.17 all review 'RHEL-09-212040 RHEL 9 must clear the page allocator to prevent use-after-free attacks. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.18 all review 'RHEL-09-212045 RHEL 9 must clear memory when it is freed to prevent use-after-free attacks. (Automated)' 'it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="init_on_free=1"

sudo grub2-mkconfig -o /boot/grub2/grub.cfg

sudo reboot
:
CIS_COMMANDS

setting 1.21 all review 'RHEL-09-213010 RHEL 9 must restrict access to the kernel message buffer. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.22 all review 'RHEL-09-213015 RHEL 9 must prevent kernel profiling by nonprivileged users. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.23 all review 'RHEL-09-213020 RHEL 9 must prevent the loading of a new kernel for later execution. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.24 all review 'RHEL-09-213025 RHEL 9 must restrict exposed kernel pointer addresses access. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.25 all review 'RHEL-09-213030 RHEL 9 must enable kernel parameters to enforce discretionary access control on hardlinks. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.26 all review 'RHEL-09-213035 RHEL 9 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.27 all review 'RHEL-09-213040 RHEL 9 must disable the kernel.core_pattern. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.33 all review 'RHEL-09-213070 RHEL 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.unprivileged_bpf_disabled 1
CIS_CHECK
setting 1.34 all review 'RHEL-09-213075 RHEL 9 must disable access to network bpf system call from nonprivileged processes. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w kernel.unprivileged_bpf_disabled=1

sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.yama.ptrace_scope 1
CIS_CHECK
setting 1.35 all review 'RHEL-09-213080 RHEL 9 must restrict usage of ptrace to descendant processes. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w kernel.yama.ptrace_scope=1

sysctl --system
:
CIS_COMMANDS

setting 1.39 all ready 'RHEL-09-213100 RHEL 9 must disable acquiring, saving, and processing core dumps. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl mask --now systemd-coredump.socket

sudo systemctl daemon-reload
:
CIS_COMMANDS

setting 1.40 all review 'RHEL-09-213105 RHEL 9 must disable the use of user namespaces. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.41 all review 'RHEL-09-213110 RHEL 9 must implement nonexecutable data to protect its memory from unauthorized code execution. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --remove-args=noexec
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled kdump
cis_svc stopped kdump
cis_svc masked kdump
cis_svc stopped kdump
CIS_CHECK
setting 1.42 all ready 'RHEL-09-213115 The kdump service on RHEL 9 must be disabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now kdump

sudo systemctl mask --now kdump
:
CIS_COMMANDS

setting 1.43 all review 'RHEL-09-214010 RHEL 9 must ensure cryptographic verification of vendor software packages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/

sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
:
CIS_COMMANDS

setting 1.47 all review 'RHEL-09-214030 RHEL 9 must be configured so that the cryptographic hashes of system files match vendor values. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
S.5....T.    /usr/bin/znew
sudo dnf provides /usr/bin/znew
[...]
gzip-1.10-8.el9.x86_64 : The GNU data compression program
[...]
sudo dnf -y reinstall gzip
[...]
sudo rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
[no output]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present subscription-manager
CIS_CHECK
setting 1.49 all ready 'RHEL-09-215010 RHEL 9 subscription-manager package must be installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y subscription-manager
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent sendmail
CIS_CHECK
setting 1.51 all review 'RHEL-09-215020 RHEL 9 must not have the sendmail package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y sendmail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nfs-utils
CIS_CHECK
setting 1.52 all review 'RHEL-09-215025 RHEL 9 must not have the nfs-utils package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y nfs-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent ypserv
CIS_CHECK
setting 1.53 all review 'RHEL-09-215030 RHEL 9 must not have the ypserv package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y ypserv
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsh-server
CIS_CHECK
setting 1.54 all review 'RHEL-09-215035 RHEL 9 must not have the rsh-server package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y rsh-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent telnet-server
CIS_CHECK
setting 1.55 all review 'RHEL-09-215040 RHEL 9 must not have the telnet-server package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y telnet-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gssproxy
CIS_CHECK
setting 1.56 all review 'RHEL-09-215045 RHEL 9 must not have the gssproxy package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y gssproxy
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent iprutils
CIS_CHECK
setting 1.57 all review 'RHEL-09-215050 RHEL 9 must not have the iprutils package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y iprutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tuned
CIS_CHECK
setting 1.58 all review 'RHEL-09-215055 RHEL 9 must not have the tuned package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y tuned
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent quagga
CIS_CHECK
setting 1.60 all review 'RHEL-09-215065 RHEL 9 must not have the quagga package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove -y quagga
:
CIS_COMMANDS

setting 1.61 all review 'RHEL-09-215070 A graphical display manager must not be installed on RHEL 9 unless approved. (Automated)' 'it removes software, so check that nothing needs it; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
sudo systemctl isolate multi-user.target

sudo dnf remove -y "xorg*"
sudo systemctl set-default multi-user.target
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssl-pkcs11
CIS_CHECK
setting 1.62 all ready 'RHEL-09-215075 RHEL 9 must have the openssl-pkcs11 package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y openssl-pkcs11
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present gnutls-utils
CIS_CHECK
setting 1.63 all ready 'RHEL-09-215080 RHEL 9 must have the gnutls-utils package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y gnutls-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nss-tools
CIS_CHECK
setting 1.64 all ready 'RHEL-09-215085 RHEL 9 must have the nss-tools package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y nss-tools
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rng-tools
CIS_CHECK
setting 1.65 all ready 'RHEL-09-215090 RHEL 9 must have the rng-tools package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rng-tools
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present s-nail
CIS_CHECK
setting 1.66 all ready 'RHEL-09-215095 RHEL 9 must have the s-nail package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y s-nail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present crypto-policies
CIS_CHECK
setting 1.67 all review 'RHEL-09-215100 RHEL 9 must have the crypto-policies package installed. (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo dnf -y install crypto-policies
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present postfix
CIS_CHECK
setting 1.68 all ready 'RHEL-09-215101 RHEL 9 must have the Postfix package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y postfix
:
CIS_COMMANDS

setting 1.69 all review 'RHEL-09-215105 RHEL 9 must implement a FIPS 140-3 compliant systemwide cryptographic policy. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sudo vi /etc/crypto-policies/policies/modules/SCOPES-AND-WILDCARDS.pmod

Disable CHACHA20-POLY1305 for the TLS protocol (OpenSSL, GnuTLS, NSS, and OpenJDK)
cipher@TLS = -CHACHA20-POLY1305
# Disable all CBC mode ciphers for the SSH protocol (libssh and OpenSSH) cipher@SSH = -*-CBC

sudo vi /etc/crypto-policies/policies/modules/OPENSSH-SUBPOLICY.pmod

# Define ciphers for OpenSSH
cipher@SSH=AES-256-GCM AES-128-GCM AES-256-CTR AES-128-CTR
Define MACs for OpenSSH
mac@SSH=HMAC-SHA2-512 HMAC-SHA2-256

sudo vi /etc/crypto-policies/policies/modules/REQUIRE.pmod

sudo update-crypto-policies --set FIPS

sudo reboot
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked autofs.service
cis_svc stopped autofs.service
CIS_CHECK
setting 1.76 all ready 'RHEL-09-231040 RHEL 9 file system automount function must be disabled unless required. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl mask --now autofs.service
:
CIS_COMMANDS

setting 1.108 all review 'RHEL-09-232010 RHEL 9 system commands must have mode 755 or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [FILE]
:
CIS_COMMANDS

setting 1.109 all review 'RHEL-09-232015 RHEL 9 library directories must have mode 755 or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.110 all review 'RHEL-09-232020 RHEL 9 library files must have mode 755 or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [FILE]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 1.111 all ready 'RHEL-09-232025 RHEL 9 /var/log directory must have mode 0755 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/messages
CIS_CHECK
setting 1.112 all ready 'RHEL-09-232030 RHEL 9 /var/log/messages file must have mode 0640 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/messages
:
CIS_COMMANDS

setting 1.113 all review 'RHEL-09-232035 RHEL 9 audit tools must have a mode of 0755 or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 1.114 all review 'RHEL-09-232040 RHEL 9 permissions of cron configuration files and directories must not be modified from the operating system defaults. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall cronie crontabs
rpm --setugids cronie crontabs
rpm --setperms cronie crontabs
:
CIS_COMMANDS

setting 1.115 all review 'RHEL-09-232045 All RHEL 9 local initialization files must have mode 0740 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chmod 0740 /home/wadea/.<INIT_FILE>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /home/wadea
CIS_CHECK
setting 1.116 all review 'RHEL-09-232050 All RHEL 9 local interactive user home directories must have mode 0750 or less permissive. (Manual)' 'CIS marks it as Manual; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /home/wadea
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/group
CIS_CHECK
setting 1.117 all ready 'RHEL-09-232055 RHEL 9 /etc/group file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/group-
CIS_CHECK
setting 1.118 all ready 'RHEL-09-232060 RHEL 9 /etc/group- file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/gshadow
CIS_CHECK
setting 1.119 all ready 'RHEL-09-232065 RHEL 9 /etc/gshadow file must have mode 0000 or less permissive to prevent unauthorized access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/passwd
CIS_CHECK
setting 1.121 all review 'RHEL-09-232075 RHEL 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/passwd-
CIS_CHECK
setting 1.122 all review 'RHEL-09-232080 RHEL 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/shadow-
CIS_CHECK
setting 1.123 all ready 'RHEL-09-232085 RHEL 9 /etc/shadow- file must have mode 0000 or less permissive to prevent unauthorized access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/group
CIS_CHECK
setting 1.124 all ready 'RHEL-09-232090 RHEL 9 /etc/group file must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/group
CIS_CHECK
setting 1.125 all ready 'RHEL-09-232095 RHEL 9 /etc/group file must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/group-
CIS_CHECK
setting 1.126 all ready 'RHEL-09-232100 RHEL 9 /etc/group- file must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/audit/
CIS_CHECK
setting 1.127 all ready 'RHEL-09-232103 RHEL 9 "/etc/audit/" must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/audit/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/audit/
CIS_CHECK
setting 1.128 all ready 'RHEL-09-232104 RHEL 9 "/etc/audit/" must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/audit/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/group-
CIS_CHECK
setting 1.129 all ready 'RHEL-09-232105 RHEL 9 /etc/group- file must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/gshadow
CIS_CHECK
setting 1.130 all ready 'RHEL-09-232110 RHEL 9 /etc/gshadow file must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/gshadow
CIS_CHECK
setting 1.131 all ready 'RHEL-09-232115 RHEL 9 /etc/gshadow file must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/passwd
CIS_CHECK
setting 1.134 all review 'RHEL-09-232130 RHEL 9 /etc/passwd file must be owned by root. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/passwd-
CIS_CHECK
setting 1.137 all review 'RHEL-09-232145 RHEL 9 /etc/passwd- file must be group-owned by root. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/shadow
CIS_CHECK
setting 1.139 all ready 'RHEL-09-232155 RHEL 9 /etc/shadow file must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/shadow-
CIS_CHECK
setting 1.140 all ready 'RHEL-09-232160 RHEL 9 /etc/shadow- file must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/shadow-
CIS_CHECK
setting 1.141 all ready 'RHEL-09-232165 RHEL 9 /etc/shadow- file must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 1.142 all ready 'RHEL-09-232170 RHEL 9 /var/log directory must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log
CIS_CHECK
setting 1.143 all ready 'RHEL-09-232175 RHEL 9 /var/log directory must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/messages
CIS_CHECK
setting 1.144 all ready 'RHEL-09-232180 RHEL 9 /var/log/messages file must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/messages
CIS_CHECK
setting 1.145 all ready 'RHEL-09-232185 RHEL 9 /var/log/messages file must be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log/messages
:
CIS_COMMANDS

setting 1.146 all review 'RHEL-09-232190 RHEL 9 system commands must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.147 all review 'RHEL-09-232195 RHEL 9 system commands must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.148 all review 'RHEL-09-232200 RHEL 9 library files must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.149 all review 'RHEL-09-232205 RHEL 9 library files must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.150 all review 'RHEL-09-232210 RHEL 9 library directories must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [DIRECTORY]
:
CIS_COMMANDS

setting 1.151 all review 'RHEL-09-232215 RHEL 9 library directories must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [DIRECTORY]
:
CIS_COMMANDS

setting 1.152 all review 'RHEL-09-232220 RHEL 9 audit tools must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_tool]
:
CIS_COMMANDS

setting 1.153 all review 'RHEL-09-232225 RHEL 9 audit tools must be group-owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.154 all review 'RHEL-09-232230 RHEL 9 cron configuration files directory must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [cron config file]
:
CIS_COMMANDS

setting 1.155 all review 'RHEL-09-232235 RHEL 9 cron configuration files directory must be group-owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [cron config file]
:
CIS_COMMANDS

setting 1.156 all review 'RHEL-09-232240 All RHEL 9 world-writable directories must be owned by root, sys, bin, or an application user. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [Public Directory]
:
CIS_COMMANDS

setting 1.157 all review 'RHEL-09-232245 A sticky bit must be set on all RHEL 9 public directories. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod a+t [World-Writable Directory]
:
CIS_COMMANDS

setting 1.158 all review 'RHEL-09-232250 All RHEL 9 local files and directories must have a valid group owner. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp <group> <file>
:
CIS_COMMANDS

setting 1.159 all review 'RHEL-09-232255 All RHEL 9 local files and directories must have a valid owner. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown <user> <file>
:
CIS_COMMANDS

setting 1.160 all review 'RHEL-09-232260 RHEL 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo restorecon -v <device_path>

sudo dnf reinstall <package_name>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/shadow
CIS_CHECK
setting 1.161 all ready 'RHEL-09-232270 RHEL 9 /etc/shadow file must have mode 0000 to prevent unauthorized access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld
CIS_CHECK
setting 1.162 all ready 'RHEL-09-251010 RHEL 9 must have the firewalld package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y firewalld
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 1.163 all review 'RHEL-09-251015 The firewalld service on RHEL 9 must be active. (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now firewalld
:
CIS_COMMANDS

setting 1.164 all review 'RHEL-09-251020 A RHEL 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems. (Manual)' 'CIS marks it as Manual; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --permanent --add-service=ssh --zone=drop

sudo firewall-cmd --reload

sudo firewall-cmd --set-default-zone=drop

sudo firewall-cmd --permanent --zone=drop --change-interface=ens33

sudo firewall-cmd --reload
:
CIS_COMMANDS

setting 1.166 all review 'RHEL-09-251035 RHEL 9 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List ... (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --reload
:
CIS_COMMANDS

setting 1.167 all review 'RHEL-09-251040 RHEL 9 network interfaces must not be in promiscuous mode. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 1.168 all review 'RHEL-09-251045 RHEL 9 must enable hardening for the Berkeley Packet Filter just-in-time compiler. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present chrony
CIS_CHECK
setting 1.169 all ready 'RHEL-09-252010 RHEL 9 must have the chrony package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y chrony
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled chronyd
cis_svc running chronyd
CIS_CHECK
setting 1.170 all ready 'RHEL-09-252015 RHEL 9 chronyd service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now chronyd
:
CIS_COMMANDS

setting 1.174 all review 'RHEL-09-252035 RHEL 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
nmcli connection modify [connection name] ipv4.dns [name server 1],[name server 2]
:
CIS_COMMANDS

setting 1.175 all review 'RHEL-09-252040 RHEL 9 must configure a DNS processing mode in Network Manager. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl reload NetworkManager
:
CIS_COMMANDS

setting 1.177 all ready 'RHEL-09-252050 RHEL 9 must be configured to prevent unrestricted mail relaying. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 1.178 all review 'RHEL-09-252060 RHEL 9 must forward mail from postmaster to the root account using a postfix alias. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo newaliases
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libreswan
CIS_CHECK
setting 1.179 all review 'RHEL-09-252065 RHEL 9 libreswan package must be installed. (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo dnf install -y libreswan
:
CIS_COMMANDS

setting 1.182 all review 'RHEL-09-253010 RHEL 9 must be configured to use TCP syncookies. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.183 all review 'RHEL-09-253015 RHEL 9 must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.184 all review 'RHEL-09-253020 RHEL 9 must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.185 all review 'RHEL-09-253025 RHEL 9 must log IPv4 packets with impossible addresses. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.186 all review 'RHEL-09-253030 RHEL 9 must log IPv4 packets with impossible addresses by default. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.187 all review 'RHEL-09-253035 RHEL 9 must use reverse path filtering on all IPv4 interfaces. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.188 all review 'RHEL-09-253040 RHEL 9 must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.189 all review 'RHEL-09-253045 RHEL 9 must not forward IPv4 source-routed packets by default. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.190 all review 'RHEL-09-253050 RHEL 9 must use a reverse-path filter for IPv4 network traffic when possible by default. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.191 all review 'RHEL-09-253055 RHEL 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.192 all review 'RHEL-09-253060 RHEL 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.193 all review 'RHEL-09-253065 RHEL 9 must not send Internet Control Message Protocol (ICMP) redirects. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.194 all review 'RHEL-09-253070 RHEL 9 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.195 all review 'RHEL-09-253075 RHEL 9 must not enable IPv4 packet forwarding unless the system is a router. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.196 all review 'RHEL-09-254010 RHEL 9 must not accept router advertisements on all IPv6 interfaces. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.197 all review 'RHEL-09-254015 RHEL 9 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.198 all review 'RHEL-09-254020 RHEL 9 must not forward IPv6 source-routed packets. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.199 all review 'RHEL-09-254025 RHEL 9 must not enable IPv6 packet forwarding unless the system is a router. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.200 all review 'RHEL-09-254030 RHEL 9 must not accept router advertisements on all IPv6 interfaces by default. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.201 all review 'RHEL-09-254035 RHEL 9 must prevent IPv6 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.202 all review 'RHEL-09-254040 RHEL 9 must not forward IPv6 source-routed packets by default. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-server
CIS_CHECK
setting 1.203 all review 'RHEL-09-255010 All RHEL 9 networked systems must have SSH installed. (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf install -y openssh-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled sshd
cis_svc running sshd
CIS_CHECK
setting 1.204 all ready 'RHEL-09-255015 All RHEL 9 networked systems must have and implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for ... (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl enable --now sshd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-clients
CIS_CHECK
setting 1.205 all review 'RHEL-09-255020 RHEL 9 must have the openssh-clients package installed. (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf install -y openssh-clients
:
CIS_COMMANDS

setting 1.207 all review 'RHEL-09-255030 RHEL 9 must log SSH connection attempts and failures to the server. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.208 all review 'RHEL-09-255035 RHEL 9 SSHD must accept public key authentication. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.210 all review 'RHEL-09-255045 RHEL 9 must not permit direct logons to the root account using remote access via SSH. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.212 all review 'RHEL-09-255055 RHEL 9 SSH daemon must be configured to use system-wide crypto policies (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall openssh-server
:
CIS_COMMANDS

setting 1.213 all review 'RHEL-09-255060 RHEL 9 must implement DOD-approved encryption ciphers to protect the confidentiality of SSH connections. (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall openssh
:
CIS_COMMANDS

setting 1.214 all review 'RHEL-09-255064 The RHEL 9 SSH client must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH client ... (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
:
CIS_COMMANDS

setting 1.215 all review 'RHEL-09-255065 The RHEL 9 SSH server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server ... (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
:
CIS_COMMANDS

setting 1.216 all review 'RHEL-09-255070 The RHEL 9 SSH client must be configured to use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of ... (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
:
CIS_COMMANDS

setting 1.217 all review 'RHEL-09-255075 The RHEL 9 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server ... (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
:
CIS_COMMANDS

setting 1.218 all review 'RHEL-09-255080 RHEL 9 must not allow a noncertificate trusted host SSH logon to the system. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.219 all review 'RHEL-09-255085 RHEL 9 must not allow users to override SSH environment variables. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.220 all review 'RHEL-09-255090 RHEL 9 must force a frequent session key renegotiation for SSH connections to the server. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.221 all review 'RHEL-09-255095 RHEL 9 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.222 all review 'RHEL-09-255100 RHEL 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
CIS_CHECK
setting 1.223 all review 'RHEL-09-255105 RHEL 9 SSH server configuration file must be group-owned by root. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner -R root '' /etc/ssh/sshd_config /etc/ssh/sshd_config.d
CIS_CHECK
setting 1.224 all review 'RHEL-09-255110 RHEL 9 SSH server configuration file must be owned by root. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown -R root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
:
CIS_COMMANDS

setting 1.225 all review 'RHEL-09-255115 RHEL 9 SSH server configuration files'\'' permissions must not be modified. (Manual)' 'CIS marks it as Manual; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall -y openssh-server
rpm --setugids openssh-server
rpm --setperms openssh-server
:
CIS_COMMANDS

setting 1.226 all ready 'RHEL-09-255120 RHEL 9 SSH private host key files must have mode 0640 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /etc/ssh/ ] || compgen -G '/etc/ssh/ssh_host*key' > /dev/null; then
   sudo chmod 0640 /etc/ssh/ssh_host*key
fi

sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.227 all ready 'RHEL-09-255125 RHEL 9 SSH public host key files must have mode 0644 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
if [ ! -d /etc/ssh/ ] || compgen -G '/etc/ssh/*key.pub' > /dev/null; then
   sudo chmod 0644 /etc/ssh/*key.pub
fi

sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.228 all review 'RHEL-09-255130 RHEL 9 SSH daemon must not allow compression or must only allow compression after successful authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.229 all review 'RHEL-09-255135 RHEL 9 SSH daemon must not allow GSSAPI authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.230 all review 'RHEL-09-255140 RHEL 9 SSH daemon must not allow Kerberos authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.231 all review 'RHEL-09-255145 RHEL 9 SSH daemon must not allow rhosts authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.232 all review 'RHEL-09-255150 RHEL 9 SSH daemon must not allow known hosts authentication. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.233 all review 'RHEL-09-255155 RHEL 9 SSH daemon must disable remote X connections for interactive users. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.234 all review 'RHEL-09-255160 RHEL 9 SSH daemon must perform strict mode checking of home directory configuration files. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.235 all review 'RHEL-09-255165 RHEL 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.236 all review 'RHEL-09-255175 RHEL 9 SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.237 all review 'RHEL-09-271010 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/01-banner-message

sudo dconf update
:
CIS_COMMANDS

setting 1.238 all review 'RHEL-09-271015 RHEL 9 must prevent a user from overriding the banner-message-enable setting for the graphical user interface. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.239 all review 'RHEL-09-271020 RHEL 9 must disable the graphical user interface automount function unless required. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.240 all review 'RHEL-09-271025 RHEL 9 must prevent a user from overriding the disabling of the graphical user interface automount function. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.241 all review 'RHEL-09-271030 RHEL 9 must disable the graphical user interface autorun function unless required. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.242 all review 'RHEL-09-271035 RHEL 9 must prevent a user from overriding the disabling of the graphical user interface autorun function. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.244 all review 'RHEL-09-271045 RHEL 9 must be able to initiate directly a session lock for all connection types using smart card when the smart card is removed. (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect select sssd with-smartcard with-smartcard-lock-on-removal

sudo dconf update
:
CIS_COMMANDS

setting 1.245 all review 'RHEL-09-271050 RHEL 9 must prevent a user from overriding the disabling of the graphical user smart card removal action. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.246 all review 'RHEL-09-271055 RHEL 9 must enable a user session lock until that user re-establishes access using established identification and authentication procedures for graphical user sessions. (Automated)' 'part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-screensaver

# Set this to true to lock the screen when the screensaver activates
lock-enabled=true

sudo dconf update
:
CIS_COMMANDS

setting 1.247 all review 'RHEL-09-271060 RHEL 9 must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.248 all review 'RHEL-09-271065 RHEL 9 must automatically lock graphical user sessions after 15 minutes of inactivity. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/00-screensaver

[org/gnome/desktop/session]
# Set the lock time out to 900 seconds before the session is considered idle idle-delay=uint32 900

sudo dconf update
:
CIS_COMMANDS

setting 1.249 all review 'RHEL-09-271070 RHEL 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.250 all review 'RHEL-09-271075 RHEL 9 must initiate a session lock for graphical user interfaces when the screensaver is activated. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/00-screensaver [org/gnome/desktop/screensaver]
lock-delay=uint32 5

sudo dconf update
:
CIS_COMMANDS

setting 1.251 all review 'RHEL-09-271080 RHEL 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.252 all review 'RHEL-09-271085 RHEL 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.253 all review 'RHEL-09-271090 RHEL 9 effective dconf policy must match the policy keyfiles. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.254 all ready 'RHEL-09-271095 RHEL 9 must disable the ability of a user to restart the system from the login screen. (Automated)' '' <<'CIS_COMMANDS'
set -e
gsettings set org.gnome.login-screen disable-restart-buttons true

sudo dconf update
:
CIS_COMMANDS

setting 1.255 all review 'RHEL-09-271100 RHEL 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.256 all review 'RHEL-09-271105 RHEL 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
gsettings set org.gnome.settings-daemon.plugins.media-keys logout "['']"

sudo dconf update
:
CIS_COMMANDS

setting 1.257 all review 'RHEL-09-271110 RHEL 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.258 all review 'RHEL-09-271115 RHEL 9 must disable the user list at logon for graphical user interfaces. (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/local.d/02-login-screen
[org/gnome/login-screen]
disable-user-list=true

sudo dconf update
:
CIS_COMMANDS

setting 1.260 all review 'RHEL-09-291015 RHEL 9 must have the USBGuard package installed. (Automated)' 'it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
sudo dnf install -y usbguard

sudo systemctl enable usbguard
sudo systemctl start usbguard

sudo systemctl status usbguard
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled usbguard
cis_svc running usbguard
CIS_CHECK
setting 1.261 all review 'RHEL-09-291020 RHEL 9 must have the USBGuard package enabled. (Automated)' 'it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now usbguard
:
CIS_COMMANDS

setting 1.263 all review 'RHEL-09-291030 RHEL 9 must block unauthorized peripherals before establishing a connection. (Manual)' 'CIS marks it as Manual; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
usbguard generate-policy --no-hash > /etc/usbguard/rules.conf
:
CIS_COMMANDS

setting 1.265 all review 'RHEL-09-291040 RHEL 9 wireless network adapters must be disabled. (Automated)' 'it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
nmcli radio all off
:
CIS_COMMANDS

setting 1.271 all review 'RHEL-09-411035 RHEL 9 system accounts must not have an interactive login shell. (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo usermod --shell /sbin/nologin <user>
:
CIS_COMMANDS

setting 1.272 all review 'RHEL-09-411040 RHEL 9 must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.274 all ready 'RHEL-09-411050 RHEL 9 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.277 all review 'RHEL-09-411065 All RHEL 9 local interactive user home directories defined in the /etc/passwd file must exist. (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo mkdir /home/wadea
sudo chown wadea /home/wadea
sudo chgrp users /home/wadea
sudo chmod 0750 /home/wadea
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' users /home/wadea
CIS_CHECK
setting 1.278 all review 'RHEL-09-411070 All RHEL 9 local interactive user home directories must be group-owned by the home directory owner'\''s primary group. (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chgrp users /home/wadea
:
CIS_COMMANDS

setting 1.280 all review 'RHEL-09-411080 RHEL 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.281 all review 'RHEL-09-411085 RHEL 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.282 all review 'RHEL-09-411090 RHEL 9 must maintain an account lock until the locked account is released by an administrator. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.283 all review 'RHEL-09-411095 RHEL 9 must not have unauthorized accounts. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sudo userdel  <unauthorized_user>
:
CIS_COMMANDS

setting 1.287 all review 'RHEL-09-411115 Local RHEL 9 initialization files must not execute world-writable programs. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 <file>
:
CIS_COMMANDS

setting 1.288 all review 'RHEL-09-412035 RHEL 9 must automatically exit interactive command shell user sessions after 10 minutes of inactivity. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
#!/bin/bash
declare -xr TMOUT=600
CIS_COMMANDS

setting 1.290 all review 'RHEL-09-412045 RHEL 9 must log username information when unsuccessful logon attempts occur. (Automated)' 'it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.297 all review 'RHEL-09-412080 RHEL 9 must terminate idle user sessions. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart systemd-logind
:
CIS_COMMANDS

setting 1.300 all review 'RHEL-09-431016 RHEL 9 must elevate the SELinux context when an administrator calls the sudo command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo -f /etc/sudoers.d/<customfile>
:
CIS_COMMANDS

setting 1.301 all review 'RHEL-09-431020 RHEL 9 must configure SELinux context type to allow the use of a nondefault faillock tally directory. (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock

sudo mkdir /var/log/faillock

sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

sudo restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils
CIS_CHECK
setting 1.302 all ready 'RHEL-09-431025 RHEL 9 must have policycoreutils package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y policycoreutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils-python-utils
CIS_CHECK
setting 1.303 all review 'RHEL-09-431030 RHEL 9 policycoreutils-python-utils package must be installed. (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo dnf install -y policycoreutils-python-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 1.304 all ready 'RHEL-09-432010 RHEL 9 must have the sudo package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y sudo
:
CIS_COMMANDS

setting 1.307 all review 'RHEL-09-432025 RHEL 9 must require users to reauthenticate for privilege escalation. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.309 all review 'RHEL-09-432035 RHEL 9 must restrict the use of the "su" command. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present fapolicyd
CIS_CHECK
setting 1.310 all ready 'RHEL-09-433010 RHEL 9 fapolicy module must be installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y fapolicyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled fapolicyd
cis_svc running fapolicyd
CIS_CHECK
setting 1.311 all review 'RHEL-09-433015 RHEL 9 fapolicy module must be enabled. (Automated)' 'it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
systemctl enable --now fapolicyd
:
CIS_COMMANDS

setting 1.315 all review 'RHEL-09-611030 RHEL 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. (Automated)' 'it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.316 all review 'RHEL-09-611035 RHEL 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/password-auth file. (Automated)' 'it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.325 all review 'RHEL-09-611080 RHEL 9 passwords must have a 24 hours minimum password lifetime restriction in /etc/shadow. (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd -n 1 [user]
:
CIS_COMMANDS

setting 1.326 all review 'RHEL-09-611085 RHEL 9 must require users to provide a password for privilege escalation. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo find /etc/sudoers /etc/sudoers.d -type f -exec sed -i '/NOPASSWD/ s/^/# /g' {} \;
:
CIS_COMMANDS

setting 1.338 all review 'RHEL-09-611155 RHEL 9 must not have accounts configured with blank or null passwords. (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd [username]

sudo passwd -l [username]
:
CIS_COMMANDS

setting 1.339 all review 'RHEL-09-611160 RHEL 9 must use the common access card (CAC) smart card driver. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo opensc-tool --set-conf-entry app:default:card_driver:cac

sudo systemctl restart pcscd
:
CIS_COMMANDS

setting 1.341 all review 'RHEL-09-611170 RHEL 9 must implement certificate status checking for multifactor authentication. (Automated)' 'it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"

sudo systemctl restart sssd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pcsc-lite
CIS_CHECK
setting 1.342 all ready 'RHEL-09-611175 RHEL 9 must have the pcsc-lite package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y pcsc-lite
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled pcscd.socket
cis_svc running pcscd.socket
CIS_CHECK
setting 1.343 all ready 'RHEL-09-611180 The pcscd service on RHEL 9 must be active. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now pcscd.socket
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc
CIS_CHECK
setting 1.344 all ready 'RHEL-09-611185 RHEL 9 must have the opensc package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y opensc
:
CIS_COMMANDS

setting 1.345 all review 'RHEL-09-611190 RHEL 9, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ssh-keygen -n [passphrase]
:
CIS_COMMANDS

setting 1.349 all review 'RHEL-09-631015 RHEL 9 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.351 all review 'RHEL-09-651010 RHEL 9 must have the AIDE package installed. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo dnf install -y aide

sudo /usr/sbin/aide --init

sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz

sudo /usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.352 all review 'RHEL-09-651015 RHEL 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.daily/aide
#!/bin/bash
/usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily aide integrity check run" root@sysname.mil
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslogd
CIS_CHECK
setting 1.357 all ready 'RHEL-09-652010 RHEL 9 must have the rsyslog package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rsyslogd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog-gnutls
CIS_CHECK
setting 1.358 all ready 'RHEL-09-652015 RHEL 9 must have the packages required for encrypting offloaded audit logs installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rsyslog-gnutls
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 1.359 all ready 'RHEL-09-652020 The rsyslog service on RHEL 9 must be active. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now rsyslog
:
CIS_COMMANDS

setting 1.360 all review 'RHEL-09-652025 RHEL 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.361 all review 'RHEL-09-652030 All RHEL 9 remote access methods must be monitored. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.366 all review 'RHEL-09-652060 RHEL 9 must use cron logging. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audit
CIS_CHECK
setting 1.367 all review 'RHEL-09-653010 RHEL 9 audit package must be installed. (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo dnf install -y audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled auditd
cis_svc running auditd
CIS_CHECK
setting 1.368 all ready 'RHEL-09-653015 RHEL 9 audit service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now auditd
:
CIS_COMMANDS

setting 1.381 all review 'RHEL-09-653080 RHEL 9 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${GROUP} /var/log/audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/audit
CIS_CHECK
setting 1.382 all ready 'RHEL-09-653085 RHEL 9 audit log directory must be owned by root to prevent unauthorized read access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit
:
CIS_COMMANDS

setting 1.383 all review 'RHEL-09-653090 RHEL 9 audit logs file must have mode 0600 or less permissive to prevent unauthorized access to the audit log. (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /var/log/audit/[audit_log_file]

sudo grep -iw log_group /etc/audit/auditd.conf

sudo chmod 0640 $log_file
sudo chmod 0440 $log_file.*

sudo chmod 0600 $log_file
sudo chmod 0400 $log_file.*
:
CIS_COMMANDS

setting 1.387 all review 'RHEL-09-653110 RHEL 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/audit/rules.d/audit.rules
sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /etc/audit/auditd.conf
CIS_CHECK
setting 1.388 all ready 'RHEL-09-653115 RHEL 9 /etc/audit/auditd.conf file must have 0640 or less permissive to prevent unauthorized access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.390 all review 'RHEL-09-653125 RHEL 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo newaliases
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audispd-plugins
CIS_CHECK
setting 1.391 all ready 'RHEL-09-653130 RHEL 9 audispd-plugins package must be installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y audispd-plugins
:
CIS_COMMANDS

setting 1.392 all review 'RHEL-09-654010 RHEL 9 must audit uses of the "execve" system call. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.393 all review 'RHEL-09-654015 RHEL 9 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.394 all review 'RHEL-09-654020 RHEL 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.395 all review 'RHEL-09-654025 RHEL 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.396 all review 'RHEL-09-654030 RHEL 9 must audit all uses of umount system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.397 all review 'RHEL-09-654035 RHEL 9 must audit all uses of the chacl command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.398 all review 'RHEL-09-654040 RHEL 9 must audit all uses of the setfacl command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.399 all review 'RHEL-09-654045 RHEL 9 must audit all uses of the chcon command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.400 all review 'RHEL-09-654050 RHEL 9 must audit all uses of the semanage command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.401 all review 'RHEL-09-654055 RHEL 9 must audit all uses of the setfiles command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.402 all review 'RHEL-09-654060 RHEL 9 must audit all uses of the setsebool command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.403 all review 'RHEL-09-654065 RHEL 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.404 all review 'RHEL-09-654070 RHEL 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.405 all review 'RHEL-09-654075 RHEL 9 must audit all uses of the delete_module system call. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.406 all review 'RHEL-09-654080 RHEL 9 must audit all uses of the init_module and finit_module system calls. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.407 all review 'RHEL-09-654085 RHEL 9 must audit all uses of the chage command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.408 all review 'RHEL-09-654090 RHEL 9 must audit all uses of the chsh command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.409 all review 'RHEL-09-654095 RHEL 9 must audit all uses of the crontab command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.410 all review 'RHEL-09-654100 RHEL 9 must audit all uses of the gpasswd command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.411 all review 'RHEL-09-654105 RHEL 9 must audit all uses of the kmod command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.412 all review 'RHEL-09-654110 RHEL 9 must audit all uses of the newgrp command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.413 all review 'RHEL-09-654115 RHEL 9 must audit all uses of the pam_timestamp_check command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.414 all review 'RHEL-09-654120 RHEL 9 must audit all uses of the passwd command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.415 all review 'RHEL-09-654125 RHEL 9 must audit all uses of the postdrop command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.416 all review 'RHEL-09-654130 RHEL 9 must audit all uses of the postqueue command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.417 all review 'RHEL-09-654135 RHEL 9 must audit all uses of the ssh-agent command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.418 all review 'RHEL-09-654140 RHEL 9 must audit all uses of the ssh-keysign command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.419 all review 'RHEL-09-654145 RHEL 9 must audit all uses of the su command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.420 all review 'RHEL-09-654150 RHEL 9 must audit all uses of the sudo command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.421 all review 'RHEL-09-654155 RHEL 9 must audit all uses of the sudoedit command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.422 all review 'RHEL-09-654160 RHEL 9 must audit all uses of the unix_chkpwd command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.423 all review 'RHEL-09-654165 RHEL 9 must audit all uses of the unix_update command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.424 all review 'RHEL-09-654170 RHEL 9 must audit all uses of the userhelper command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.425 all review 'RHEL-09-654175 RHEL 9 must audit all uses of the usermod command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.426 all review 'RHEL-09-654180 RHEL 9 must audit all uses of the mount command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.427 all review 'RHEL-09-654185 Successful/unsuccessful uses of the init command in RHEL 9 must generate an audit record. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.428 all review 'RHEL-09-654190 Successful/unsuccessful uses of the poweroff command in RHEL 9 must generate an audit record. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.429 all review 'RHEL-09-654195 Successful/unsuccessful uses of the reboot command in RHEL 9 must generate an audit record. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.430 all review 'RHEL-09-654200 Successful/unsuccessful uses of the shutdown command in RHEL 9 must generate an audit record. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.431 all review 'RHEL-09-654205 Successful/unsuccessful uses of the umount system call in RHEL 9 must generate an audit record. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.432 all review 'RHEL-09-654210 Successful/unsuccessful uses of the umount2 system call in RHEL 9 must generate an audit record. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.433 all review 'RHEL-09-654215 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.434 all review 'RHEL-09-654220 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.440 all review 'RHEL-09-654250 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.441 all review 'RHEL-09-654255 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.451 all review 'RHEL-09-672025 RHEL 9 must use mechanisms meeting the requirements of applicable federal laws, executive orders, directives, policies, regulations, standards, and guidance for authentication to a cryptographic ... (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo ln -s /etc/crypto-policies/back-ends/krb5.config /usr/share/crypto-policies/FIPS/krb5.txt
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
