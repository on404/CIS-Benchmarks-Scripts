#!/usr/bin/env bash
# CIS Red Hat Enterprise Linux 10 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_red_hat_enterprise_linux_10_stig_v1.sh                             list the settings, change nothing
#   ./cat2_red_hat_enterprise_linux_10_stig_v1.sh --show                      list them with their commands and checks
#   ./cat2_red_hat_enterprise_linux_10_stig_v1.sh --check                     audit this computer against the settings, change nothing
#   sudo ./cat2_red_hat_enterprise_linux_10_stig_v1.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./cat2_red_hat_enterprise_linux_10_stig_v1.sh --apply --only ID      run one setting, also a "review" one
#   ./cat2_red_hat_enterprise_linux_10_stig_v1.sh --undo BACKUP               list what a backup would put back
#   sudo ./cat2_red_hat_enterprise_linux_10_stig_v1.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='rhel'; WANT_VERSION='10'
NAME='cat2_red_hat_enterprise_linux_10_stig_v1'; PRODUCT='Red Hat Enterprise Linux 10 STIG'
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

TOTAL=323; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.10 all review 'RHEL-10-001020 RHEL 10 must ensure cryptographic verification of vendor software packages.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/

sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent nfs-utils
CIS_CHECK
setting 1.15 all review 'RHEL-10-200010 RHEL 10 must not have the "nfs-utils" package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove nfs-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gssproxy
CIS_CHECK
setting 1.17 all review 'RHEL-10-200030 RHEL 10 must not have the "gssproxy" package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove gssproxy
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tuned
CIS_CHECK
setting 1.18 all review 'RHEL-10-200040 RHEL 10 must not have the tuned package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove tuned
:
CIS_COMMANDS

setting 1.19 all review 'RHEL-10-200050 RHEL 10 must not have a Trivial File Transfer Protocol (TFTP) server package installed unless it is required by the mission, and if required, the TFTP daemon must be configured to operate in secure ...' 'the benchmark does not say that it can be automated; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove tftp-server

sudo systemctl edit tftp.service

sudo systemctl daemon-reload
sudo systemctl restart tftp.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent unbound
CIS_CHECK
setting 1.20 all review 'RHEL-10-200060 RHEL 10 must not have the unbound package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove unbound
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gdm
CIS_CHECK
setting 1.22 all review 'RHEL-10-200080 RHEL 10 must not have the "gdm" package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove gdm
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present subscription-manager
CIS_CHECK
setting 1.24 all review 'RHEL-10-200500 RHEL 10 must have the "subscription-manager" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install subscription-manager
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present nss-tools
CIS_CHECK
setting 1.25 all review 'RHEL-10-200510 RHEL 10 must have the "nss-tools" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install nss-tools
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present s-nail
CIS_CHECK
setting 1.26 all review 'RHEL-10-200520 RHEL 10 must have the "s-nail" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install s-nail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld
CIS_CHECK
setting 1.27 all review 'RHEL-10-200530 RHEL 10 must have the "firewalld" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install firewalld
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 1.28 all review 'RHEL-10-200531 RHEL 10 must have the "firewalld" service set to active.' 'the benchmark does not say that it can be automated; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now firewalld
:
CIS_COMMANDS

setting 1.29 all review 'RHEL-10-200532 RHEL 10 must employ a deny-all, allow-by-exception policy for allowing connections to other systems.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --permanent --add-service=ssh --zone=drop

sudo firewall-cmd --reload

sudo firewall-cmd --set-default-zone=drop

sudo firewall-cmd --permanent --zone=drop --change-interface=ens33

sudo firewall-cmd --reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present chrony
CIS_CHECK
setting 1.30 all review 'RHEL-10-200540 RHEL 10 must have the "chrony" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install chrony
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled chronyd
cis_svc running chronyd
CIS_CHECK
setting 1.31 all review 'RHEL-10-200541 RHEL 10 must enable the chronyd service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now chronyd
:
CIS_COMMANDS

setting 1.32 all review 'RHEL-10-200542 RHEL 10 must disable the chrony daemon from acting as a server.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart chronyd
:
CIS_COMMANDS

setting 1.33 all review 'RHEL-10-200543 RHEL 10 must disable network management of the chrony daemon.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart chronyd
:
CIS_COMMANDS

setting 1.34 all review 'RHEL-10-200560 RHEL 10 must have the USBGuard package installed.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
sudo dnf -y install usbguard

sudo systemctl enable usbguard
sudo systemctl start usbguard

sudo systemctl status usbguard
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled usbguard
cis_svc running usbguard
CIS_CHECK
setting 1.35 all review 'RHEL-10-200561 RHEL 10 must have the USBGuard package enabled.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now usbguard
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils
CIS_CHECK
setting 1.38 all review 'RHEL-10-200570 RHEL 10 must have the "policycoreutils" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install policycoreutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils-python-utils
CIS_CHECK
setting 1.39 all review 'RHEL-10-200580 RHEL 10 must have the "policycoreutils-python-utils" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install policycoreutils-python-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present sudo
CIS_CHECK
setting 1.40 all review 'RHEL-10-200590 RHEL 10 must have the "sudo" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install sudo
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present fapolicyd
CIS_CHECK
setting 1.41 all review 'RHEL-10-200600 RHEL 10 must have the "fapolicy" module installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install fapolicyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled fapolicyd
cis_svc running fapolicyd
CIS_CHECK
setting 1.42 all review 'RHEL-10-200601 RHEL 10 must enable the "fapolicy" module.' 'the benchmark does not say that it can be automated; it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
systemctl enable --now fapolicyd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pcsc-lite
CIS_CHECK
setting 1.43 all review 'RHEL-10-200610 RHEL 10 must have the "pcsc-lite" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install pcsc-lite
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled pcscd.socket
cis_svc running pcscd.socket
CIS_CHECK
setting 1.45 all review 'RHEL-10-200611 RHEL 10 must have the "pcscd" service set to active.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now pcscd.socket
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pcsc-lite-ccid
CIS_CHECK
setting 1.46 all review 'RHEL-10-200612 RHEL 10 must have the "pcsc-lite-ccid" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install pcsc-lite-ccid
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc
CIS_CHECK
setting 1.47 all review 'RHEL-10-200620 RHEL 10 must have the "opensc" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install opensc
:
CIS_COMMANDS

setting 1.48 all review 'RHEL-10-200621 RHEL 10 must use the common access card (CAC) smart card driver.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo opensc-tool --set-conf-entry app:default:card_drivers:cac

sudo systemctl restart pcscd
:
CIS_COMMANDS

setting 1.49 all review 'RHEL-10-200630 RHEL 10 must have the Advanced Intrusion Detection Environment (AIDE) package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install aide

sudo /usr/sbin/aide --init

sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz

sudo /usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.52 all review 'RHEL-10-200633 RHEL 10 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.daily/aide
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslogd
CIS_CHECK
setting 1.55 all review 'RHEL-10-200640 RHEL 10 must have the "rsyslog" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install rsyslogd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled rsyslog
cis_svc running rsyslog
CIS_CHECK
setting 1.56 all review 'RHEL-10-200641 RHEL 10 must have the rsyslog service set to active.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now rsyslog
:
CIS_COMMANDS

setting 1.58 all review 'RHEL-10-200643 RHEL 10 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.60 all review 'RHEL-10-200645 RHEL 10 must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog
:
CIS_COMMANDS

setting 1.61 all review 'RHEL-10-200646 RHEL 10 must encrypt, via the gtls driver, the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog
:
CIS_COMMANDS

setting 1.62 all review 'RHEL-10-200647 RHEL 10 must monitor all remote access methods.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.63 all review 'RHEL-10-200648 RHEL 10 must use cron logging.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog-gnutls
CIS_CHECK
setting 1.64 all review 'RHEL-10-200650 RHEL 10 must have the packages required for encrypting off-loaded audit logs installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install rsyslog-gnutls
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present audit
CIS_CHECK
setting 1.65 all review 'RHEL-10-200660 RHEL 10 must have the "audit" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled auditd
cis_svc running auditd
CIS_CHECK
setting 1.66 all review 'RHEL-10-200661 RHEL 10 must enable the audit service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now auditd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present libreswan
CIS_CHECK
setting 1.68 all review 'RHEL-10-200680 RHEL 10 must have the "libreswan" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install libreswan
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present postfix
CIS_CHECK
setting 1.69 all review 'RHEL-10-200690 RHEL 10 must notify designated personnel if baseline configurations are changed in an unauthorized manner.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install postfix
:
CIS_COMMANDS

setting 1.70 all review 'RHEL-10-200692 RHEL 10 must be configured to prevent unrestricted mail relaying.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present cronie
CIS_CHECK
setting 1.71 all review 'RHEL-10-200700 RHEL 10 must have the "cronie" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install cronie
:
CIS_COMMANDS

setting 1.72 all review 'RHEL-10-200691 RHEL 10 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) of an audit processing failure.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo newaliases
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-server
CIS_CHECK
setting 1.73 all review 'RHEL-10-200720 RHEL 10 must have a Secure Shell (SSH) server installed for all networked systems.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf -y install openssh-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled sshd
cis_svc running sshd
CIS_CHECK
setting 1.74 all review 'RHEL-10-200721 RHEL 10 must, for all networked systems, have and implement Secure Shell (SSH) to protect the confidentiality and integrity of transmitted and received information.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now sshd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-clients
CIS_CHECK
setting 1.75 all review 'RHEL-10-200722 RHEL 10 must have the "openssh-clients" package installed.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf -y install openssh-clients
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present pkcs11-provider
CIS_CHECK
setting 1.76 all review 'RHEL-10-200730 RHEL 10 must have the "pkcs11-provider" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install pkcs11-provider
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present gnutls-utils
CIS_CHECK
setting 1.77 all review 'RHEL-10-200740 RHEL 10 must have the "gnutls-utils" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install gnutls-utils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/group
CIS_CHECK
setting 1.87 all review 'RHEL-10-400000 RHEL 10 must be configured so that the "/etc/group" file is owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/group
CIS_CHECK
setting 1.88 all review 'RHEL-10-400005 RHEL 10 must be configured so that the "/etc/group" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/group-
CIS_CHECK
setting 1.89 all review 'RHEL-10-400010 RHEL 10 must be configured so that the "/etc/group-" file is owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/group-
CIS_CHECK
setting 1.90 all review 'RHEL-10-400015 RHEL 10 must be configured so that the "/etc/group-" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/gshadow
CIS_CHECK
setting 1.91 all review 'RHEL-10-400020 RHEL 10 must be configured so that the "/etc/gshadow" file is owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/gshadow
CIS_CHECK
setting 1.92 all review 'RHEL-10-400025 RHEL 10 must be configured so that the "/etc/gshadow" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/gshadow-
CIS_CHECK
setting 1.93 all review 'RHEL-10-400030 RHEL 10 must be configured so that the "/etc/gshadow-" file is owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/gshadow-
CIS_CHECK
setting 1.94 all review 'RHEL-10-400035 RHEL 10 must be configured so that the "/etc/gshadow-" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/passwd
CIS_CHECK
setting 1.95 all review 'RHEL-10-400040 RHEL 10 must be configured so that the "/etc/passwd" file is owned by "root".' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/passwd
CIS_CHECK
setting 1.96 all review 'RHEL-10-400045 RHEL 10 must be configured so that the "/etc/passwd" file is group-owned by "root".' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/passwd-
CIS_CHECK
setting 1.97 all review 'RHEL-10-400050 RHEL 10 must be configured so that the "/etc/passwd-" file is owned by "root".' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/passwd-
CIS_CHECK
setting 1.98 all review 'RHEL-10-400055 RHEL 10 must be configured so that the "/etc/passwd-" file is group-owned by "root".' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/shadow
CIS_CHECK
setting 1.99 all review 'RHEL-10-400060 RHEL 10 must be configured so that the "/etc/shadow" file is owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/shadow
CIS_CHECK
setting 1.100 all review 'RHEL-10-400065 RHEL 10 must be configured so that the "/etc/shadow" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/shadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/shadow-
CIS_CHECK
setting 1.101 all review 'RHEL-10-400070 RHEL 10 must be configured so that the "/etc/shadow-" file is owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/shadow-
CIS_CHECK
setting 1.102 all review 'RHEL-10-400075 RHEL 10 must be configured so that the "/etc/shadow-" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/shadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log
CIS_CHECK
setting 1.103 all review 'RHEL-10-400085 RHEL 10 must be configured so that the "/var/log" directory is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 1.104 all review 'RHEL-10-400080 RHEL 10 must be configured so that the "/var/log" directory is owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/messages
CIS_CHECK
setting 1.105 all review 'RHEL-10-400090 RHEL 10 must be configured so that the "/var/log/"messages file is owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/messages
CIS_CHECK
setting 1.106 all review 'RHEL-10-400095 RHEL 10 must be configured so that the "/var/log/messages" file is group-owned by "root".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log/messages
:
CIS_COMMANDS

setting 1.107 all review 'RHEL-10-400105 RHEL 10 must be configured so that system commands are group-owned by root or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.108 all review 'RHEL-10-400110 RHEL 10 must be configured so that library files are owned by "root".' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.109 all review 'RHEL-10-400100 RHEL 10 must be configured so that system commands are owned by "root".' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.110 all review 'RHEL-10-400120 RHEL 10 must be configured so that library directories are owned by "root".' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [DIRECTORY]
:
CIS_COMMANDS

setting 1.111 all review 'RHEL-10-400125 RHEL 10 must be configured so that library directories are group-owned by "root" or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [DIRECTORY]
:
CIS_COMMANDS

setting 1.112 all review 'RHEL-10-400115 RHEL 10 must be configured so that library files are group-owned by "root" or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.113 all review 'RHEL-10-400135 RHEL 10 must be configured so that cron configuration files directories are group-owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [cron config file]
:
CIS_COMMANDS

setting 1.114 all review 'RHEL-10-400130 RHEL 10 must be configured so that cron configuration file directories are owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [cron config file]
:
CIS_COMMANDS

setting 1.115 all review 'RHEL-10-400145 RHEL 10 must be configured so that all system device files are correctly labeled to prevent unauthorized modification.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo restorecon -v <device_path>

sudo dnf reinstall <package_name>
:
CIS_COMMANDS

setting 1.116 all review 'RHEL-10-400140 RHEL 10 must be configured so that world-writable directories are owned by root, sys, bin, or an application user.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown [root or system account] [Public Directory]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
CIS_CHECK
setting 1.117 all review 'RHEL-10-400150 RHEL 10 must be configured so that the Secure Shell (SSH) server configuration file is group-owned by "root".' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner -R root '' /etc/ssh/sshd_config /etc/ssh/sshd_config.d
CIS_CHECK
setting 1.118 all review 'RHEL-10-400155 RHEL 10 must be configured so that the Secure Shell (SSH) server configuration file is owned by "root".' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown -R root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' users /home/disauser
CIS_CHECK
setting 1.119 all review 'RHEL-10-400160 RHEL 10 must ensure that all local interactive user home directories are group-owned by the home directory owner'\''s primary group.' 'the benchmark does not say that it can be automated; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chgrp users /home/disauser
:
CIS_COMMANDS

setting 1.120 all review 'RHEL-10-400165 RHEL 10 must enforce group ownership of audit logs by "root" or by a restricted logging group to prevent unauthorized read access.' 'the benchmark does not say that it can be automated; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${GROUP} /var/log/audit
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/audit
CIS_CHECK
setting 1.121 all review 'RHEL-10-400170 RHEL 10 must enforce "root" ownership of the audit log directory to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit
:
CIS_COMMANDS

setting 1.122 all review 'RHEL-10-400175 RHEL 10 must enforce "root" ownership of audit logs to prevent unauthorized access.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_log_file]
:
CIS_COMMANDS

setting 1.123 all review 'RHEL-10-400180 RHEL 10 must enforce group ownership by "root" or a restricted logging group for audit log files to prevent unauthorized access.' 'the benchmark does not say that it can be automated; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${log_group} ${log_file}
:
CIS_COMMANDS

setting 1.124 all review 'RHEL-10-400185 RHEL 10 must set mode "0600" or less permissive for the audit logs file to prevent unauthorized access to the audit log.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /var/log/audit/[audit_log_file]

sudo grep -iw log_group /etc/audit/auditd.conf

sudo chmod 0640 $log_file
sudo chmod 0440 $log_file.*

sudo chmod 0600 $log_file
sudo chmod 0400 $log_file.*
:
CIS_COMMANDS

setting 1.125 all review 'RHEL-10-400190 RHEL 10 must enforce the audit log directory to have a mode of "0750" or less permissive to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0700 /var/log/audit

sudo service auditd restart
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /etc/audit/
CIS_CHECK
setting 1.126 all review 'RHEL-10-400195 RHEL 10 must enforce root ownership of the "/etc/audit/" directory.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chown root /etc/audit/
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /etc/audit/
CIS_CHECK
setting 1.127 all review 'RHEL-10-400200 RHEL 10 must enforce root group ownership of the "/etc/audit/" directory.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chgrp root /etc/audit/
:
CIS_COMMANDS

setting 1.128 all review 'RHEL-10-400205 RHEL 10 must enforce mode "755" or less permissive for system commands.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [FILE]
:
CIS_COMMANDS

setting 1.129 all review 'RHEL-10-400210 RHEL 10 must enforce mode "755" or less permissive on library directories.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.130 all review 'RHEL-10-400215 RHEL 10 must enforce mode "755" or less permissive for library files.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [FILE]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 1.131 all review 'RHEL-10-400220 RHEL 10 must enforce mode "0755" or less permissive for the "/var/log" directory.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/messages
CIS_CHECK
setting 1.132 all review 'RHEL-10-400225 RHEL 10 must enforce mode "0640" or less permissive for the "/var/log/messages" file.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/messages
:
CIS_COMMANDS

setting 1.133 all review 'RHEL-10-400230 RHEL 10 must be configured to prohibit modification of permissions for cron configuration files and directories from the operating system defaults.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall cronie crontabs
rpm --setugids cronie crontabs
rpm --setperms cronie crontabs
:
CIS_COMMANDS

setting 1.134 all review 'RHEL-10-400235 RHEL 10 must enforce mode "0740" or less permissive for local initialization files.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chmod 0740 /home/disauser/.<INIT_FILE>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/group
CIS_CHECK
setting 1.135 all review 'RHEL-10-400245 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/group" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/group
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0750 /home/disauser
CIS_CHECK
setting 1.136 all review 'RHEL-10-400240 RHEL 10 must enforce mode "0750" or less permissive for local interactive user home directories.' 'the benchmark does not say that it can be automated; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /home/disauser
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/group-
CIS_CHECK
setting 1.137 all review 'RHEL-10-400250 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/group-" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/group-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/gshadow
CIS_CHECK
setting 1.138 all review 'RHEL-10-400255 RHEL 10 must enforce mode "0000" or less permissive for the "/etc/gshadow" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/gshadow
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/gshadow-
CIS_CHECK
setting 1.139 all review 'RHEL-10-400260 RHEL 10 must enforce mode "0000" or less permissive for the "/etc/gshadow-" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/gshadow-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/passwd
CIS_CHECK
setting 1.140 all review 'RHEL-10-400265 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/passwd" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/passwd
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0644 /etc/passwd-
CIS_CHECK
setting 1.141 all review 'RHEL-10-400270 RHEL 10 must enforce mode "0644" or less permissive for "/etc/passwd-" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/passwd-
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/shadow-
CIS_CHECK
setting 1.142 all review 'RHEL-10-400275 RHEL 10 must enforce mode "0000" or less permissive for "/etc/shadow-" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/shadow-
:
CIS_COMMANDS

setting 1.143 all review 'RHEL-10-400280 RHEL 10 must be configured so that a sticky bit is set on all public directories.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod a+t [World-Writable Directory]
:
CIS_COMMANDS

setting 1.144 all review 'RHEL-10-400285 RHEL 10 must be configured so that all local files and directories have a valid group owner.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp <group> <file>
:
CIS_COMMANDS

setting 1.145 all review 'RHEL-10-400290 RHEL 10 must be configured so that all local files and directories must have a valid owner.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown <user> <file>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0000 /etc/shadow
CIS_CHECK
setting 1.146 all review 'RHEL-10-400295 RHEL 10 must enforce mode "0000" for "/etc/shadow" to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0000 /etc/shadow
:
CIS_COMMANDS

setting 1.147 all review 'RHEL-10-400300 RHEL 10 must be configured so that audit tools are owned by "root".' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_tool]
:
CIS_COMMANDS

setting 1.148 all review 'RHEL-10-400305 RHEL 10 must be configured so that audit tools are group-owned by "root".' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.155 all review 'RHEL-10-400340 RHEL 10 must enforce mode "0600" or less permissive for Secure Shell (SSH) private host key files.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /etc/ssh/ssh_host*key

sudo systemctl restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /boot/grub2/grub.cfg
CIS_CHECK
setting 1.156 all review 'RHEL-10-400345 RHEL 10 must enforce "root" group ownership of the "/boot/grub2/grub.cfg" file.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chgrp root /boot/grub2/grub.cfg
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /boot/grub2/grub.cfg
CIS_CHECK
setting 1.157 all review 'RHEL-10-400350 RHEL 10 must enforce "root" ownership of the "/boot/grub2/grub.cfg" file.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chown root /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.164 all review 'RHEL-10-400450 RHEL 10 must enforce a mode of "0755" or less permissive for audit tools.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 1.165 all review 'RHEL-10-400500 RHEL 10 must prohibit local initialization files from executing world-writable programs.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 <file>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled systemd-journald
cis_svc running systemd-journald
CIS_CHECK
setting 1.166 all review 'RHEL-10-500000 RHEL 10 must enable the systemd-journald service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now systemd-journald
:
CIS_COMMANDS

setting 1.167 all review 'RHEL-10-500005 RHEL 10 must enable auditing of processes that start prior to the audit daemon.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="audit=1"
:
CIS_COMMANDS

setting 1.168 all review 'RHEL-10-500010 RHEL 10 must audit local events.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.169 all review 'RHEL-10-500015 RHEL 10 must write audit records to disk.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.170 all review 'RHEL-10-500020 RHEL 10 must log username information when unsuccessful login attempts occur.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.171 all review 'RHEL-10-500025 RHEL 10 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /etc/audit/rules.d/audit.rules
sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.172 all review 'RHEL-10-500030 RHEL 10 must allocate an "audit_backlog_limit" of sufficient size to capture processes that start prior to the audit daemon.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args=audit_backlog_limit=8192
:
CIS_COMMANDS

setting 1.174 all review 'RHEL-10-500040 RHEL 10 must take action when allocated audit record storage volume reaches 75 percent of the audit record storage capacity.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.175 all review 'RHEL-10-500045 RHEL 10 must label all off-loaded audit logs before sending them to the central log server.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.177 all review 'RHEL-10-500105 RHEL 10 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.178 all review 'RHEL-10-500110 RHEL 10 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.179 all review 'RHEL-10-500115 RHEL 10 must take appropriate action when the internal event queue is full.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.180 all review 'RHEL-10-500120 RHEL 10 must produce audit records containing information to establish the identity of any individual or process associated with the event.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.181 all review 'RHEL-10-500125 RHEL 10 must periodically flush audit records to disk to ensure that audit records are not lost.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.182 all review 'RHEL-10-500205 RHEL 10 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.183 all review 'RHEL-10-500210 RHEL 10 must notify the system administrator (SA) and/or information system security officer (ISSO) (at a minimum) of an audit processing failure.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.184 all review 'RHEL-10-500215 RHEL 10 must log Secure Shell (SSH) connection attempts and failures to the server.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.185 all review 'RHEL-10-500300 RHEL 10 must generate audit records for successful and unsuccessful uses of the "execve" system call.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.186 all review 'RHEL-10-500310 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and "lremovexattr" system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.187 all review 'RHEL-10-500320 RHEL 10 must generate audit records for successful and unsuccessful uses of "umount" system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.188 all review 'RHEL-10-500330 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chacl" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.189 all review 'RHEL-10-500340 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setfacl" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.190 all review 'RHEL-10-500350 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chcon" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.191 all review 'RHEL-10-500360 RHEL 10 must generate audit records for successful and unsuccessful uses of the "semanage" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.192 all review 'RHEL-10-500370 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setfiles" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.193 all review 'RHEL-10-500380 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setsebool" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.194 all review 'RHEL-10-500390 RHEL 10 must generate audit records for successful and unsuccessful uses of the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.195 all review 'RHEL-10-500400 RHEL 10 must generate audit records for successful and unsuccessful uses of the "delete_module" system call.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.196 all review 'RHEL-10-500410 RHEL 10 must generate audit records for successful and unsuccessful uses of the "init_module" and "finit_module" system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.197 all review 'RHEL-10-500420 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chage" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.198 all review 'RHEL-10-500430 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chsh" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.199 all review 'RHEL-10-500440 RHEL 10 must generate audit records for successful and unsuccessful uses of the "crontab" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.200 all review 'RHEL-10-500450 RHEL 10 must generate audit records for successful and unsuccessful uses of the "gpasswd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.201 all review 'RHEL-10-500460 RHEL 10 must generate audit records for successful and unsuccessful uses of the "kmod" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.202 all review 'RHEL-10-500470 RHEL 10 must generate audit records for successful and unsuccessful uses of the "newgrp" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.203 all review 'RHEL-10-500480 RHEL 10 must generate audit records for successful and unsuccessful uses of the "pam_timestamp_check" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.204 all review 'RHEL-10-500490 RHEL 10 must generate audit records for successful and unsuccessful uses of the "passwd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.205 all review 'RHEL-10-500500 RHEL 10 must generate audit records for successful and unsuccessful uses of the "postdrop" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.206 all review 'RHEL-10-500510 RHEL 10 must generate audit records for successful and unsuccessful uses of the "postqueue" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.207 all review 'RHEL-10-500520 RHEL 10 must generate audit records for successful and unsuccessful uses of the ssh-agent command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.208 all review 'RHEL-10-500530 RHEL 10 must generate audit records for successful and unsuccessful uses of the "ssh-keysign" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.209 all review 'RHEL-10-500540 RHEL 10 must generate audit records for successful and unsuccessful uses of the "su" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.210 all review 'RHEL-10-500550 RHEL 10 must generate audit records for successful and unsuccessful uses of the "sudo" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.211 all review 'RHEL-10-500560 RHEL 10 must generate audit records for successful and unsuccessful uses of the "sudoedit" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.212 all review 'RHEL-10-500570 RHEL 10 must generate audit records for successful and unsuccessful uses of the "unix_chkpwd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.213 all review 'RHEL-10-500580 RHEL 10 must generate audit records for successful and unsuccessful uses of the "unix_update" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.214 all review 'RHEL-10-500590 RHEL 10 must generate audit records for successful and unsuccessful uses of the "userhelper" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.215 all review 'RHEL-10-500600 RHEL 10 must generate audit records for successful and unsuccessful uses of the "usermod" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.216 all review 'RHEL-10-500610 RHEL 10 must generate audit records for successful and unsuccessful uses of the "mount" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.217 all review 'RHEL-10-500620 RHEL 10 must generate audit records for successful and unsuccessful uses of the "init" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.218 all review 'RHEL-10-500630 RHEL 10 must generate audit records for successful and unsuccessful uses of the "poweroff" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.219 all review 'RHEL-10-500640 RHEL 10 must generate audit records for successful and unsuccessful uses of the "reboot" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.220 all review 'RHEL-10-500650 RHEL 10 must generate audit records for successful and unsuccessful uses of the shutdown command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.221 all review 'RHEL-10-500660 RHEL 10 must generate audit records for successful and unsuccessful uses of the "umount" system call.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.222 all review 'RHEL-10-500670 RHEL 10 must generate audit records for successful and unsuccessful uses of the "umount2" system call.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.223 all review 'RHEL-10-500680 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.224 all review 'RHEL-10-500690 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect the "/etc/sudoers.d/" directory.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.225 all review 'RHEL-10-500700 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/group".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.226 all review 'RHEL-10-500710 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/gshadow".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.227 all review 'RHEL-10-500720 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/opasswd".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.228 all review 'RHEL-10-500730 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/passwd".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.229 all review 'RHEL-10-500740 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/shadow".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.230 all review 'RHEL-10-500750 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/var/log/faillock".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.231 all review 'RHEL-10-500760 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/var/log/lastlog".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.232 all review 'RHEL-10-500780 RHEL 10 must generate audit records for all uses of the "chmod", "fchmod", "fchmodat", and "fchmodat2" syscalls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.233 all review 'RHEL-10-500790 RHEL 10 must generate audit records for all uses of the "chown", "fchown", "fchownat", and "lchown" syscalls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.234 all review 'RHEL-10-500810 RHEL 10 must generate audit records for all uses of the "rename", "unlink", "rmdir", "renameat", "renameat2", and "unlinkat" system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
:
CIS_COMMANDS

setting 1.235 all review 'RHEL-10-600000 RHEL 10 must require a boot loader superuser password.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-setpassword
:
CIS_COMMANDS

setting 1.236 all review 'RHEL-10-600010 RHEL 10 must require a unique superusers name upon booting into single-user and maintenance modes.' 'the benchmark does not say that it can be automated; a file has to be edited; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grub2-mkconfig -o /boot/grub2/grub.cfg --update-bls-cmdline

sudo reboot
:
CIS_COMMANDS

setting 1.237 all review 'RHEL-10-600020 RHEL 10 must not assign an interactive login shell for system accounts.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo usermod --shell /sbin/nologin <user>
:
CIS_COMMANDS

setting 1.239 all review 'RHEL-10-600110 RHEL 10 must, for user account passwords, have a 60-day maximum password lifetime restriction.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd -x 60 [user]
:
CIS_COMMANDS

setting 1.242 all review 'RHEL-10-600140 RHEL 10 must automatically expire temporary accounts within 72 hours.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.244 all review 'RHEL-10-600160 RHEL 10 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.247 all review 'RHEL-10-600190 RHEL 10 must ensure that all local interactive user home directories defined in the "/etc/passwd" file must exist.' 'the benchmark does not say that it can be automated; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo mkdir /home/disauser
sudo chown disauser /home/disauser
sudo chgrp users /home/disauser
sudo chmod 0750 /home/disauser
:
CIS_COMMANDS

setting 1.255 all review 'RHEL-10-600270 RHEL 10 must enforce that passwords have a 24 hours/1 day minimum lifetime restriction in "/etc/shadow".' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd -n 1 [user]
:
CIS_COMMANDS

setting 1.264 all review 'RHEL-10-600415 RHEL 10 must automatically lock the root account until the root account is released by an administrator when three unsuccessful login attempts occur during a 15-minute time period.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.265 all review 'RHEL-10-600420 RHEL 10 must automatically lock an account when three unsuccessful login attempts occur during a 15-minute time period.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.266 all review 'RHEL-10-600425 RHEL 10 must maintain an account lock until the locked account is released by an administrator.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.268 all review 'RHEL-10-600450 RHEL 10 must not have unauthorized accounts.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sudo userdel  <unauthorized_user>
:
CIS_COMMANDS

setting 1.269 all review 'RHEL-10-600455 RHEL 10 must not allow blank or null passwords.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature without-nullok
:
CIS_COMMANDS

setting 1.270 all review 'RHEL-10-600460 RHEL 10 must not have accounts configured with blank or null passwords.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd [username]

sudo passwd -l [username]
:
CIS_COMMANDS

setting 1.274 all review 'RHEL-10-600500 RHEL 10 must restrict the use of the "su" command.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo vi /etc/pam.d/su

sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
:
CIS_COMMANDS

setting 1.277 all review 'RHEL-10-600530 RHEL 10 must require users to reauthenticate for privilege escalation.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.281 all review 'RHEL-10-600600 RHEL 10 must configure the use of the pam_faillock.so module in the "/etc/pam.d/system-auth" file.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.282 all review 'RHEL-10-600610 RHEL 10 must configure the use of the pam_faillock.so module in the "/etc/pam.d/password-auth" file.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.294 all review 'RHEL-10-700020 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user login.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.295 all review 'RHEL-10-700030 RHEL 10 must prevent a user from overriding the banner-message-enable setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.301 all review 'RHEL-10-700120 RHEL 10 must mount "/boot" with the "nodev" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /boot
:
CIS_COMMANDS

setting 1.302 all review 'RHEL-10-700125 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on the "/boot" directory.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /boot
:
CIS_COMMANDS

setting 1.303 all review 'RHEL-10-700130 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on the "/boot/efi" directory.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /boot/efi
:
CIS_COMMANDS

setting 1.304 all review 'RHEL-10-700135 RHEL 10 must mount "/dev/shm" with the "nodev" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.305 all review 'RHEL-10-700140 RHEL 10 must mount "/dev/shm" with the "noexec" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.306 all review 'RHEL-10-700145 RHEL 10 must mount "/dev/shm" with the "nosuid" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.307 all review 'RHEL-10-700150 RHEL 10 must mount "/tmp" with the "nodev" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /tmp
:
CIS_COMMANDS

setting 1.308 all review 'RHEL-10-700155 RHEL 10 must mount "/tmp" with the "noexec" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /tmp
:
CIS_COMMANDS

setting 1.309 all review 'RHEL-10-700160 RHEL 10 must mount "/tmp" with the "nosuid" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /tmp
:
CIS_COMMANDS

setting 1.310 all review 'RHEL-10-700165 RHEL 10 must mount "/var" with the "nodev" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var
:
CIS_COMMANDS

setting 1.311 all review 'RHEL-10-700170 RHEL 10 must mount "/var/log" with the "nodev" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var/log
:
CIS_COMMANDS

setting 1.312 all review 'RHEL-10-700175 RHEL 10 must mount "/var/log" with the "noexec" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var/log
:
CIS_COMMANDS

setting 1.313 all review 'RHEL-10-700180 RHEL 10 must mount "/var/log" with the "nosuid" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var/log
:
CIS_COMMANDS

setting 1.314 all review 'RHEL-10-700185 RHEL 10 must mount "/var/tmp" with the "nodev" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.315 all review 'RHEL-10-700190 RHEL 10 must mount "/var/tmp" with the "noexec" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.316 all review 'RHEL-10-700195 RHEL 10 must mount "/var/tmp" with the "nosuid" option.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.319 all review 'RHEL-10-700410 RHEL 10 must elevate the SELinux context when an administrator calls the sudo command.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo visudo -f /etc/sudoers.d/
:
CIS_COMMANDS

setting 1.321 all review 'RHEL-10-700430 RHEL 10 must configure SELinux context type to allow the use of a nondefault faillock tally directory.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock

sudo mkdir /var/log/faillock

sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

sudo restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 1.322 all review 'RHEL-10-700500 RHEL 10 must be configured so that Secure Shell (SSH) public host key files have mode "0644" or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/ssh/*key.pub

sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.323 all review 'RHEL-10-700510 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow Generic Security Service Application Program Interface (GSSAPI) authentication.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.324 all review 'RHEL-10-700520 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow Kerberos authentication.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.325 all review 'RHEL-10-700530 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow rhosts authentication.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.326 all review 'RHEL-10-700540 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow known hosts authentication.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.327 all review 'RHEL-10-700550 RHEL 10 must be configured so that the Secure Shell (SSH) daemon disables remote X connections for interactive users.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.328 all review 'RHEL-10-700560 RHEL 10 must be configured so that the Secure Shell (SSH) daemon performs strict mode checking of home directory configuration files.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.329 all review 'RHEL-10-700570 RHEL 10 must be configured so that the Secure Shell (SSH) daemon displays the date and time of the last successful account login upon an SSH login.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.330 all review 'RHEL-10-700580 RHEL 10 must be configured so that the Secure Shell (SSH) daemon prevents remote hosts from connecting to the proxy display.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.331 all review 'RHEL-10-700590 RHEL 10 must be configured so that Secure Shell (SSH) server configuration files'\'' permissions are not modified.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo rpm --setugids openssh-server
sudo rpm --setperms openssh-server
:
CIS_COMMANDS

setting 1.332 all review 'RHEL-10-700600 RHEL 10 must be configured so that SSHD accepts public key authentication.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.333 all review 'RHEL-10-700610 RHEL 10 must be configured so that SSHD does not allow blank passwords.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.334 all review 'RHEL-10-700620 RHEL 10 must not permit direct logins to the root account using remote access via Secure Shell (SSH).' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.335 all review 'RHEL-10-700630 RHEL 10 must not allow a noncertificate trusted host Secure Shell (SSH) login to the system.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.338 all review 'RHEL-10-700660 RHEL 10 must be configured so that all network connections associated with Secure Shell (SSH) traffic terminate after becoming unresponsive.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.339 all review 'RHEL-10-700670 RHEL 10 must forward mail from postmaster to the root account using a postfix alias.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo newaliases
:
CIS_COMMANDS

setting 1.340 all review 'RHEL-10-700680 RHEL 10 must not have a "shosts.equiv" file on the system.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo rm /[path]/[to]/[file]/shosts.equiv
:
CIS_COMMANDS

setting 1.341 all review 'RHEL-10-700690 RHEL 10 must not have any ".shosts" files on the system.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo rm /[path]/[to]/[file]/.shosts
:
CIS_COMMANDS

setting 1.342 all review 'RHEL-10-700700 RHEL 10 must prevent a user from overriding the disabling of the graphical user interface automount function.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/00-security-settings-lock

sudo dconf update
:
CIS_COMMANDS

setting 1.343 all review 'RHEL-10-700710 RHEL 10 must prevent a user from overriding the disabling of the graphical user interface autorun function.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/00-security-settings-lock

sudo dconf update
:
CIS_COMMANDS

setting 1.345 all review 'RHEL-10-700730 RHEL 10 must prevent a user from overriding the disabling of the graphical user smart card removal action.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.346 all review 'RHEL-10-700740 RHEL 10 must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.347 all review 'RHEL-10-700750 RHEL 10 must automatically lock graphical user sessions after 15 minutes of inactivity.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-screensaver

sudo dconf update
:
CIS_COMMANDS

setting 1.348 all review 'RHEL-10-700760 RHEL 10 must prevent a user from overriding the session idle-delay setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.349 all review 'RHEL-10-700770 RHEL 10 must initiate a session lock for graphical user interfaces when the screensaver is activated.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-screensaver

sudo dconf update
:
CIS_COMMANDS

setting 1.350 all review 'RHEL-10-700780 RHEL 10 must prevent a user from overriding the session lock-delay setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.351 all review 'RHEL-10-700790 RHEL 10 must conceal, via the session lock, information previously visible on the display with a publicly viewable image.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-security-settings

sudo vi /etc/dconf/db/local.d/locks/00-security-settings-lock

sudo dconf update
:
CIS_COMMANDS

setting 1.352 all review 'RHEL-10-700800 RHEL 10 must ensure effective dconf policy matches the policy keyfiles.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dconf update
:
CIS_COMMANDS

setting 1.353 all review 'RHEL-10-700810 RHEL 10 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.354 all review 'RHEL-10-700820 RHEL 10 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/locks/session

sudo dconf update
:
CIS_COMMANDS

setting 1.355 all review 'RHEL-10-700830 RHEL 10 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-media-keys

sudo dconf update
:
CIS_COMMANDS

setting 1.356 all review 'RHEL-10-700840 RHEL 10 must disable the user list at login for graphical user interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/02-login-screen

sudo dconf update
:
CIS_COMMANDS

setting 1.357 all review 'RHEL-10-700850 RHEL 10 must be configured to disable USB mass storage.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/usb-storage.conf
:
CIS_COMMANDS

setting 1.358 all review 'RHEL-10-700860 RHEL 10 must disable Bluetooth.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/bluetooth.conf
:
CIS_COMMANDS

setting 1.359 all review 'RHEL-10-700870 RHEL 10 must disable wireless network adapters.' 'the benchmark does not say that it can be automated; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
nmcli radio all off
:
CIS_COMMANDS

setting 1.360 all review 'RHEL-10-700880 RHEL 10 must disable the graphical user interface automounter unless required.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/dconf/db/local.d/00-security-settings

sudo dconf update
:
CIS_COMMANDS

setting 1.362 all review 'RHEL-10-700900 RHEL 10 must implement nonexecutable data to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --remove-args=noexec
:
CIS_COMMANDS

setting 1.364 all review 'RHEL-10-700930 RHEL 10 must be configured with a timeout interval for the Secure Shell (SSH) daemon.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.365 all review 'RHEL-10-700940 RHEL 10 must not default to the graphical display manager unless approved.' 'the benchmark does not say that it can be automated; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
sudo systemctl set-default multi-user.target
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled debug-shell.service
cis_svc stopped debug-shell.service
cis_svc masked debug-shell.service
cis_svc stopped debug-shell.service
CIS_CHECK
setting 1.368 all review 'RHEL-10-700970 RHEL 10 must disable the debug-shell systemd service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now debug-shell.service
sudo systemctl mask --now debug-shell.service
:
CIS_COMMANDS

setting 1.369 all review 'RHEL-10-700980 RHEL 10 must disable the ability of systemd to spawn an interactive boot process.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
:
CIS_COMMANDS

setting 1.370 all review 'RHEL-10-700990 RHEL 10 must disable virtual system calls.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.371 all review 'RHEL-10-701000 RHEL 10 must clear the page allocator to prevent use-after-free attacks.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.372 all review 'RHEL-10-701010 RHEL 10 must clear memory when it is freed to prevent use-after-free attacks.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="init_on_free=1"
:
CIS_COMMANDS

setting 1.373 all review 'RHEL-10-701020 RHEL 10 must enable mitigations against processor-based vulnerabilities.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="pti=on"
:
CIS_COMMANDS

setting 1.374 all review 'RHEL-10-701030 RHEL 10 must restrict access to the kernel message buffer.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-dmesg_restrict.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.375 all review 'RHEL-10-701040 RHEL 10 must prevent kernel profiling by nonprivileged users.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_perf_event_paranoid.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.377 all review 'RHEL-10-701060 RHEL 10 must restrict exposed kernel pointer address access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_kptr_restrict.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.378 all review 'RHEL-10-701070 RHEL 10 must enable kernel parameters to enforce discretionary access control (DAC) on hardlinks.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-fs_protected_hardlinks.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.379 all review 'RHEL-10-701080 RHEL 10 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-fs_protected_symlinks.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.380 all review 'RHEL-10-701090 RHEL 10 must disable the "kernel.core_pattern".' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_core_pattern.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.381 all review 'RHEL-10-701100 RHEL 10 must be configured to disable the Controller Area Network (CAN) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/can.conf
:
CIS_COMMANDS

setting 1.382 all review 'RHEL-10-701110 RHEL 10 must disable the Stream Control Transmission Protocol (SCTP) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/sctp.conf
:
CIS_COMMANDS

setting 1.383 all review 'RHEL-10-701120 RHEL 10 must disable the Transparent Inter Process Communication (TIPC) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/modprobe.d/tipc.conf
:
CIS_COMMANDS

setting 1.384 all review 'RHEL-10-701130 RHEL 10 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_randomize_va_space.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.385 all review 'RHEL-10-701140 RHEL 10 must restrict usage of ptrace to descendant processes.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_yama.ptrace_scope.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.386 all review 'RHEL-10-701150 RHEL 10 must disable core dump backtraces.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo vi /etc/systemd/coredump.conf:
:
CIS_COMMANDS

setting 1.387 all review 'RHEL-10-701160 RHEL 10 must disable storing core dumps.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo vi /etc/systemd/coredump.conf
:
CIS_COMMANDS

setting 1.388 all review 'RHEL-10-701170 RHEL 10 must disable core dumps for all users.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo vi /etc/security/limits.d/core_dumps.conf
:
CIS_COMMANDS

setting 1.389 all review 'RHEL-10-701180 RHEL 10 must disable acquiring, saving, and processing core dumps.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl mask --now systemd-coredump.socket

sudo systemctl daemon-reload
:
CIS_COMMANDS

setting 1.390 all review 'RHEL-10-701190 RHEL 10 must implement nonexecutable data to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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
setting 1.391 all review 'RHEL-10-701200 RHEL 10 must disable the kdump service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now kdump

sudo systemctl mask --now kdump
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc masked autofs.service
cis_svc stopped autofs.service
CIS_CHECK
setting 1.392 all review 'RHEL-10-701210 RHEL 10 must disable file system automount function unless required.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl mask --now autofs.service
:
CIS_COMMANDS

setting 1.394 all review 'RHEL-10-701230 RHEL 10 must implement certificate status checking for multifactor authentication.' 'the benchmark does not say that it can be automated; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"

sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.395 all review 'RHEL-10-701240 RHEL 10 must, for PKI-based authentication, enforce authorized access to the corresponding private key.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ssh-keygen -N [passphrase]
:
CIS_COMMANDS

setting 1.396 all review 'RHEL-10-701250 RHEL 10 must require authentication to access emergency mode.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo mkdir /etc/systemd/system/emergency.service.d/

sudo cp  /usr/lib/systemd/system/emergency.service /etc/systemd/system/emergency.service.d/emergency.service.conf

sudo vi /etc/systemd/system/emergency.service.d/emergency.service.conf

sudo systemctl daemon-reload
:
CIS_COMMANDS

setting 1.397 all review 'RHEL-10-701260 RHEL 10 must require authentication to access single-user mode.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo mkdir /etc/systemd/system/rescue.service.d/

sudo cp  /usr/lib/systemd/system/rescue.service /etc/systemd/system/rescue.service.d/rescue.service.conf

sudo vi /etc/systemd/system/rescue.service.d/rescue.service.conf

sudo systemctl daemon-reload
:
CIS_COMMANDS

setting 1.399 all review 'RHEL-10-701280 RHEL 10 must map the authenticated identity to the user or group account for public key infrastructure (PKI)-based authentication.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.400 all review 'RHEL-10-701290 RHEL 10 must prohibit the use of cached authenticators after one day.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.401 all review 'RHEL-10-800000 RHEL 10 must control remote access methods.' 'the benchmark does not say that it can be automated; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --permanent --add-port=port_number/tcp

sudo firewall-cmd --permanent --add-service=service_name
:
CIS_COMMANDS

setting 1.402 all review 'RHEL-10-800010 RHEL 10 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments ...' 'the benchmark does not say that it can be automated; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --reload
:
CIS_COMMANDS

setting 1.403 all review 'RHEL-10-800020 RHEL 10 must enforce that network interfaces not be in promiscuous mode.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 1.404 all review 'RHEL-10-800030 RHEL 10 must disable access to the network bpf system call from nonprivileged processes.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_unprivileged_bpf_disabled

sudo sysctl --system
:
CIS_COMMANDS

setting 1.406 all review 'RHEL-10-800050 RHEL 10 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time compiler.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-net_core-bpf_jit_harden.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.407 all review 'RHEL-10-800060 RHEL 10 must have at least two name servers configured for systems using Domain Name Server (DNS) resolution.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
nmcli connection modify [connection name] ipv4.dns [name server 1],[name server 2]
:
CIS_COMMANDS

setting 1.409 all review 'RHEL-10-800080 RHEL 10 must be configured to use Transmission Control Protocol (TCP) syncookies.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_tcp_syncookies.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.410 all review 'RHEL-10-800090 RHEL 10 must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_accept_redirects.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.411 all review 'RHEL-10-800100 RHEL 10 must not forward Internet Protocol version 4 (IPv4) source-routed packets.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_accept_source.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.412 all review 'RHEL-10-800110 RHEL 10 must log Internet Protocol version 4 (IPv4) packets with impossible addresses.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_log_martians.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.413 all review 'RHEL-10-800120 RHEL 10 must log Internet Protocol version 4 (IPv4) packets with impossible addresses by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_log_martians.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.414 all review 'RHEL-10-800130 RHEL 10 must use reverse path filtering on all Internet Protocol version 4 (IPv4) interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_rp_filter.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.415 all review 'RHEL-10-800140 RHEL 10 must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_accept_redirects.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.416 all review 'RHEL-10-800150 RHEL 10 must not forward Internet Protocol version 4 (IPv4) source-routed packets by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-ipv4_accept_source_route.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.417 all review 'RHEL-10-800160 RHEL 10 must use a reverse-path filter for Internet Protocol version 4 (IPv4) network traffic when possible by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_rp_filter.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.418 all review 'RHEL-10-800170 RHEL 10 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_icmp_echo_ignore_broadcasts.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.419 all review 'RHEL-10-800180 RHEL 10 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_icmp_ignore_bogus_error_responses.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.420 all review 'RHEL-10-800190 RHEL 10 must not send Internet Control Message Protocol (ICMP) redirects.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_send_redirects.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.421 all review 'RHEL-10-800200 RHEL 10 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_send_redirects.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.422 all review 'RHEL-10-800210 RHEL 10 must not enable Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router.' 'the benchmark does not say that it can be automated; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_forwarding.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.423 all review 'RHEL-10-800220 RHEL 10 must not accept router advertisements on all Internet Protocol version 6 (IPv6) interfaces.' 'the benchmark does not say that it can be automated; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv4_accept_ra.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.424 all review 'RHEL-10-800230 RHEL 10 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv6_accept_redirects.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.425 all review 'RHEL-10-800240 RHEL 10 must not forward Internet Protocol version 6 (IPv6) source-routed packets.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv6_accept_source_route.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.426 all review 'RHEL-10-800250 RHEL 10 must not enable Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router.' 'the benchmark does not say that it can be automated; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv6_forwarding.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.427 all review 'RHEL-10-800260 RHEL 10 must not accept router advertisements on all Internet Protocol version 6 (IPv6) interfaces by default.' 'the benchmark does not say that it can be automated; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv6_accept_ra.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.428 all review 'RHEL-10-800270 RHEL 10 must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv6_accept_redirects.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.429 all review 'RHEL-10-800280 RHEL 10 must not forward Internet Protocol version 6 (IPv6) source-routed packets by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/ipv6_accept_source_route.conf

sudo sysctl --system
:
CIS_COMMANDS

setting 1.431 all review 'RHEL-10-800300 RHEL 10 must configure a DNS processing mode in Network Manager to avoid conflicts with other Domain Name Server (DNS) managers and to not leak DNS queries to untrusted networks.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl reload NetworkManager
:
CIS_COMMANDS

setting 1.432 all review 'RHEL-10-800310 RHEL 10 must be configured to operate in secure mode if the Trivial File Transfer Protocol (TFTP) server service is required.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl edit tftp.service

sudo systemctl daemon-reload
sudo systemctl restart tftp.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /etc/audit/auditd.conf
CIS_CHECK
setting 1.433 all review 'RHEL-10-900000 RHEL 10 must enforce mode "0640" or less for the "/etc/audit/auditd.conf" file to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.434 all review 'RHEL-10-900100 RHEL 10 must prevent unauthorized changes to the audit system.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo service auditd restart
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
