#!/usr/bin/env bash
# CIS Red Hat Enterprise Linux 8 STIG Benchmark v2.0.0 - STIG
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./stig_red_hat_enterprise_linux_8_stig_v2.sh                             list the settings, change nothing
#   ./stig_red_hat_enterprise_linux_8_stig_v2.sh --show                      list them with their commands and checks
#   ./stig_red_hat_enterprise_linux_8_stig_v2.sh --check                     audit this computer against the settings, change nothing
#   sudo ./stig_red_hat_enterprise_linux_8_stig_v2.sh --apply                run every "ready" setting (saves a backup first)
#   sudo ./stig_red_hat_enterprise_linux_8_stig_v2.sh --apply --only ID      run one setting, also a "review" one
#   ./stig_red_hat_enterprise_linux_8_stig_v2.sh --undo BACKUP               list what a backup would put back
#   sudo ./stig_red_hat_enterprise_linux_8_stig_v2.sh --undo BACKUP --apply  put back the files that run changed
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check),
#   --no-backup (no backup before --apply), --backup-path DIR (also back up DIR, for example /opt/app/conf)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; CHECK=0; FORCE=0; BACKUP=1; PROFILE=""; ONLY=" "; SKIP=" "; UNDO=""; EXTRA_ROOTS=""; ROOTS=""
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='rhel'; WANT_VERSION='8'
NAME='stig_red_hat_enterprise_linux_8_stig_v2'; PRODUCT='Red Hat Enterprise Linux 8 STIG'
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

TOTAL=159; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2.1.6 all review 'Ensure cryptographic verification of vendor software packages (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/

rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
:
CIS_COMMANDS

setting 1.2.2.2 all review 'Ensure vendor packaged system security patches and updates are installed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
dnf update

dnf needs-restarting -r
:
CIS_COMMANDS

setting 1.2.2.3 all review 'Ensure Operating System is a vendor-supported release (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
dnf update
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present policycoreutils
CIS_CHECK
setting 1.3.1.8 all ready 'Ensure the operating system has the policycoreutils package installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y policycoreutils
:
CIS_COMMANDS

setting 1.3.1.10 all review 'Ensure SELinux prevents nonprivileged users from executing privileged functions (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
semanage login -a -s sysadm_u <username>

semanage login -m -s sysadm_u <username>

semanage login -a -s staff_u <username>

semanage login -m -s staff_u <username>

semanage login -a -s user_u <username>

semanage login -m -s user_u <username>

sudo setsebool -P ssh_sysadm_login on
:
CIS_COMMANDS

setting 1.4.5 all review 'Ensure a unique name is set as the superusers account (BIOS) (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.4.6 all review 'Ensure a unique name is set as the superusers account (UEFI) (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
:
CIS_COMMANDS

setting 1.4.7 all review 'Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed seven times within two seconds (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
:
CIS_COMMANDS

setting 1.4.8 all review 'Ensure GRUB 2 is configured to enable page poisoning to mitigate use-after-free vulnerabilities (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.4.9 all review 'Ensure GRUB 2 is configured to enable poisoning of SLUB/SLAB objects to mitigate use-after-free vulnerabilities (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="slub_debug=P"
:
CIS_COMMANDS

setting 1.4.10 all review 'Ensure GRUB 2 is configured to disable vsyscalls (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.5.5 all review 'Ensure the storing of core dumps is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.5.6 all review 'Ensure the operating system is not configured to acquire save or process core dumps (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
systemctl disable --now systemd-coredump.socket
systemctl mask systemd-coredump.socket
Created symlink /etc/systemd/system/systemd-coredump.socket -> /dev/null

systemctl daemon-reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled kdump.service
CIS_CHECK
setting 1.5.7 all ready 'Ensure kernel core dumps are disabled unless needed (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable kdump.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-net_core_sysctl.conf "net.core.bpf_jit_harden = 2"
cis_sysctl net.core.bpf_jit_harden 2
CIS_CHECK
setting 1.5.8 all ready 'Ensure the operating system enables hardening for the BPF JIT (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-net_core_sysctl.conf "net.core.bpf_jit_harden = 2"

sysctl -w net.core.bpf_jit_harden=2
:
CIS_COMMANDS

setting 1.5.9 all review 'Ensure kernel page-table isolation is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="pti=on"
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-user_sysctl.conf "user.max_user_namespaces = 0"
cis_sysctl user.max_user_namespaces 0
CIS_CHECK
setting 1.5.11 all ready 'Ensure the operating system disables the use of user namespaces (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-user_sysctl.conf "user.max_user_namespaces = 0"

sysctl -w user.max_user_namespaces=0
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.kexec_load_disabled 1
CIS_CHECK
setting 1.5.12 all ready 'Ensure kernel image loading is disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.kexec_load_disabled = 1"

sysctl -w kernel.kexec_load_disabled=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-fs_sysctl.conf "fs.protected_symlinks = 1"
cis_sysctl fs.protected_symlinks 1
CIS_CHECK
setting 1.5.13 all ready 'Ensure the operating system is configured to enable DAC on symlinks (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-fs_sysctl.conf "fs.protected_symlinks = 1"

sysctl -w fs.protected_symlinks=1
:
CIS_COMMANDS

setting 1.5.14 all review 'Ensure the operating system is configured to boot to the command line (Manual)' 'CIS marks it as Manual; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
systemctl set-default multi-user.target
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl fs.protected_hardlinks 1
CIS_CHECK
setting 1.5.15 all ready 'Ensure the operating system is configured to enable DAC on hardlinks (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-fs_sysctl.conf "fs.protected_hardlinks = 1"

sysctl -w fs.protected_hardlinks=1
:
CIS_COMMANDS

setting 1.5.16 all review 'Ensure the operating system restricts exposed kernel pointer addresses access (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.dmesg_restrict 1
CIS_CHECK
setting 1.5.17 all ready 'Ensure the operating system is configured to restrict access to the kernel message buffer (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.dmesg_restrict = 1"

sysctl -w kernel.dmesg_restrict=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.perf_event_paranoid 2
CIS_CHECK
setting 1.5.19 all ready 'Ensure the operating system is configured to prevent kernel profiling by unprivileged users (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.perf_event_paranoid = 2"

sysctl -w kernel.perf_event_paranoid=2
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_has_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.yama.ptrace_scope = 1"
cis_sysctl kernel.yama.ptrace_scope 1
CIS_CHECK
setting 1.5.20 all ready 'Ensure the operating system restricts usage of ptrace to descendant processes (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.yama.ptrace_scope = 1"

sysctl -w kernel.yama.ptrace_scope=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_sysctl kernel.unprivileged_bpf_disabled 1
CIS_CHECK
setting 1.5.21 all ready 'Ensure the operating system prevents privilege escalation through the kernel by disabling access to the bpf syscall (Automated)' '' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/sysctl.d/60-kernel_sysctl.conf "kernel.unprivileged_bpf_disabled = 1"

sysctl -w kernel.unprivileged_bpf_disabled=1
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc disabled ctrl-alt-del.target
cis_svc masked ctrl-alt-del.target
CIS_CHECK
setting 1.5.22 all ready 'Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable ctrl-alt-del.target
systemctl mask ctrl-alt-del.target

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.6.8 all review 'Ensure system-wide crypto policy is FIPS (Automated)' 'it also needs file content or a setting that is not a command; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup --enable

reboot
:
CIS_COMMANDS

setting 1.6.10 all review 'Ensure system-wide crypto policies are in effect (Automated)' 'the command in the PDF is not complete, so this one was written by hand' <<'CIS_COMMANDS'
set -e
sed -ri 's/^\s*CRYPTO_POLICY\s*=/# &/' /etc/sysconfig/sshd
:
CIS_COMMANDS

setting 1.6.11 all review 'Ensure the operating system implements certificate status checking for multifactor authentication (Automated)' 'it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.6.12 all review 'Ensure the OpenSSL library is configured to use only ciphers employing FIPS 140-2-approved algorithms (Automated)' 'FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup --enable
:
CIS_COMMANDS

setting 1.8.10 all review 'Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed when using a graphical user interface (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.8.12 all review 'Ensure the operating system initiates a session lock a for graphical user interfaces when the screensaver is activated (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver
[org/gnome/desktop/screensaver]
lock-delay=uint32 5

dconf update
:
CIS_COMMANDS

setting 1.8.14 all review 'Ensure the operating system disables the user logon list for graphical user interfaces (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   if ! grep -P -- '^\h*\[org/gnome/login-screen\]\h*$', then
      printf '\n%s' "[org/gnome/login-screen]" "disable-user-list=true" >> /etc/dconf/db/gdm.d/00-login-screen
   else
      cis_add_lines /etc/dconf/db/gdm.d/00-login-screen "disable-user-list=true"
   fi
}

dconf update
CIS_COMMANDS

setting 1.8.15 all review 'Ensure GDM login banner displays the Mandatory DoD Notice and Consent Banner (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
dconf update
systemctl reload-or-restart gdm
:
CIS_COMMANDS

setting 1.8.16 all review 'Ensure the operating system prevents users from overriding the session idle-delay setting for the graphical user interface (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.17 all review 'Ensure the operating system prevents users from overriding the screensaver lock-enabled setting for the graphical user interface (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.19 all review 'Ensure the operating system enables a user'\''s session lock until that user re-establishes access (Automated)' 'part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
vi /etc/dconf/db/local.d/00-screensaver

# Set this to true to lock the screen when the screensaver activates
lock-enabled=true

dconf update
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present tmux
CIS_CHECK
setting 1.9 all review 'Ensure the "tmux" package installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
dnf install -y tmux
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rng-tools
CIS_CHECK
setting 1.10 all ready 'Ensure the system has the packages required to enable the hardware random number generator entropy gatherer service (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y rng-tools
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present mailx
CIS_CHECK
setting 1.11 all ready 'Ensure the mailx package is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y mailx
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present opensc
CIS_CHECK
setting 1.12 all ready 'Ensure the operating system accepts PIV credentials (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y opensc
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssl-pkcs11
CIS_CHECK
setting 1.13 all ready 'Ensure the operating system has the packages required for multifactor authentication (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y openssl-pkcs11
:
CIS_COMMANDS

setting 2.1.22 all review 'Ensure automated bug reporting tools are not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y abrt*
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent sendmail
CIS_CHECK
setting 2.1.24 all review 'Ensure the sendmail package is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y sendmail
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent rsh-server
CIS_CHECK
setting 2.1.25 all review 'Ensure the rsh-server package is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y rsh-server
:
CIS_COMMANDS

setting 2.1.26 all review 'Ensure system daemons are prevented from using Kerberos for authentication (Automated)' 'it deletes the Kerberos keys, which can block domain sign-in' <<'CIS_COMMANDS'
set -e
find /etc -mount -maxdepth 1 -type f -name '*.keytab' -exec rm -f {} +
:
CIS_COMMANDS

setting 2.1.27 all review 'Ensure the operating system is configured to mask the debug-shell systemd service (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
systemctl mask debug-shell.service
Created symlink /etc/systemd/system/debug-shell.service -> /dev/null

systemctl daemon-reload
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent gssproxy
CIS_CHECK
setting 2.1.28 all review 'Ensure the gssproxy package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y gssproxy
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent iprutils
CIS_CHECK
setting 2.1.29 all review 'Ensure the iprutils package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y iprutils
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent krb5-server
CIS_CHECK
setting 2.1.30 all review 'Ensure the krb5-server package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y krb5-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tftp-server
CIS_CHECK
setting 2.1.31 all review 'Ensure a TFTP server has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y tftp-server
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg absent tuned
CIS_CHECK
setting 2.1.32 all review 'Ensure the tuned package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y tuned
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc running rngd.service
cis_svc enabled rngd.service
CIS_CHECK
setting 2.1.33 all ready 'Ensure the operating system has enabled the hardware random number generator entropy gatherer service (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl start rngd.service
systemctl enable rngd.service
:
CIS_COMMANDS

setting 2.1.34 all ready 'Ensure the operating system is configured to prevent unrestricted mail relaying (Automated)' '' <<'CIS_COMMANDS'
set -e
postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 2.2.6 all review 'Ensure krb5-workstation is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove -y krb5-workstation

dnf update krb5-workstation
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present usbguard.x86_64
CIS_CHECK
setting 2.5.1 all review 'Ensure USBGuard is installed on the operating system (Automated)' 'it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
dnf install -y usbguard.x86_64
:
CIS_COMMANDS

setting 2.5.2 all review 'Ensure USBGuard has a policy configured (Manual)' 'CIS marks it as Manual; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
usbguard generate-policy > /etc/usbguard/rules.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled usbguard.service
cis_svc running usbguard.service
CIS_CHECK
setting 2.5.4 all review 'Ensure the usbguard service is enabled and active (Automated)' 'it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
systemctl enable usbguard.service
systemctl start usbguard.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present fapolicyd.x86_64
CIS_CHECK
setting 2.6.1 all ready 'Ensure fapolicyd is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y fapolicyd.x86_64
:
CIS_COMMANDS

setting 2.6.2 all review 'Ensure fapolicyd employs a deny-all, permit-by-exception policy (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
mount | egrep '^tmpfs| ext4| ext3| xfs' | awk '{ printf "%s\n", $3 }' >> /etc/fapolicyd/fapolicyd.mounts
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled fapolicyd
cis_svc running fapolicyd
CIS_CHECK
setting 2.6.3 all review 'Ensure fapolicyd is enabled and running (Automated)' 'it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
systemctl enable --now fapolicyd
:
CIS_COMMANDS

setting 3.1.4 all review 'Ensure network interfaces are not in promiscuous mode (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 3.2.5 all review 'Ensure atm kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="atm" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
CIS_COMMANDS

setting 3.2.6 all review 'Ensure bluetooth kernel module is not available (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="bluetooth" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
CIS_COMMANDS

setting 3.2.7 all review 'Ensure can kernel module is not available (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="can" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
CIS_COMMANDS

setting 3.3.12 all review 'Ensure net.ipv4.conf.all.forwarding is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 3.4 all review 'Ensure at least two name servers are configured if using DNS resolution (Automated)' 'it empties the DNS settings, so names stop working unless this machine resolves them itself' <<'CIS_COMMANDS'
set -e
echo -n > /etc/resolv.conf
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc enabled firewalld
cis_svc running firewalld
CIS_CHECK
setting 4.1.3 all review 'Ensure firewalld service is enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now enable firewalld
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present firewalld.noarch
CIS_CHECK
setting 4.1.7 all ready 'Ensure "firewalld" is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install -y firewalld.noarch
:
CIS_COMMANDS

setting 4.1.8 all review 'Ensure "firewalld" is configured to employ a deny-all, allow- by-exception policy for allowing connections to other systems (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --new-zone=[custom]
cp /usr/lib/firewalld/zones/drop.xml /etc/firewalld/zones/[custom].xml

firewall-cmd --reload

firewall-cmd --set-default-zone=[custom]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present openssh-server.x86_64
CIS_CHECK
setting 5.1.1 all review 'Ensure openssh-server is installed (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
dnf install -y openssh-server.x86_64
:
CIS_COMMANDS

setting 5.1.24 all review 'Ensure sshd private key files have a passcode (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ssh-keygen -n <passphrase>
:
CIS_COMMANDS

setting 5.1.26 all review 'Ensure sshd ClientAliveInterval is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.27 all review 'Ensure sshd ClientAliveCountMax is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.32 all review 'Ensure sshd StrictModes is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.33 all review 'Ensure sshd Banner is configured to display the Standard Mandatory DoD Notice and Consent Banner (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
a_dod_banner=("You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only." "" "By using this IS (which includes any device attached to this IS), you consent to the following conditions:" "" "-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration" "testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and" "counterintelligence (CI) investigations." "" "-At any time, the USG may inspect and seize data stored on this IS." "" "-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search," "and may be disclosed or used for any USG-authorized purpose." "" "-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal" "benefit or privacy." "" "-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of" "the content of privileged communications, or work product, related to personal representation or services by attorneys," "psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User" "Agreement for details.")
printf '%s\n' "${a_dod_banner[@]}" > "$(sshd -T | awk '$1 == "banner" {print $2}')"
:
CIS_COMMANDS

setting 5.1.34 all review 'Ensure sshd IgnoreUserKnownHosts is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.36 all review 'Ensure sshd KerberosAuthentication is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.37 all review 'Ensure sshd RekeyLimit is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.38 all review 'Ensure sshd PrintLastLog is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc unmasked sshd.service
cis_svc enabled sshd.service
cis_svc running sshd.service
CIS_CHECK
setting 5.1.39 all ready 'Ensure SSH is loaded and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask sshd.service
systemctl --now enable sshd.service
:
CIS_COMMANDS

setting 5.2.11 all review 'Ensure pam_succeed_if does not exist in /etc/pam.d/sudo (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
vi /etc/pam.d/sudo
:
CIS_COMMANDS

setting 5.3.3.1.4 all review 'Ensure deny is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.6 all review 'Ensure fail_interval is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.8 all review 'Ensure unlock_time is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.10 all review 'Ensure dir is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.12 all review 'Ensure silent is set on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.14 all review 'Ensure audit is set on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.16 all review 'Ensure even_deny_root is set on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.18 all review 'Ensure the use of a non-default faillock tally directory while SELinux enforces a targeted policy (Manual)' 'CIS marks it as Manual; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
mkdir /var/log/faillock

semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 5.3.3.1.19 all review 'Ensure the use of a non-default faillock tally directory on the pam_faillock module while SELinux enforces a targeted policy (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 5.3.3.4.5 all review 'Ensure pam_unix includes a FIPS 140-2 approved hashing algorithm (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P --'^\h*password\h+(requisite|required|sufficient)\h+pam_unix\.so\h+([^#\n\r]+\h+)?sha512\b' "$l_pam_profile_path"/{password,system}-auth
}

#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   for l_authselect_file in "$l_pam_profile_path"/password-auth "$l_pam_profile_path"/system-auth; do
      if grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?sha512\b' "$l_authselect_file"; then
         echo "- The sha512 password hashing algorithm is correctly set"
      elif grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?(md5|bigcrypt|sha256|blowfish|yescrypt)\b' "$l_authselect_file"; then
         echo "- An incorrect password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(md5|bigcrypt|sha256|blowfish|yescrypt)(\s*.*)$/\1\4 sha512/g' "$l_authselect_file"
      else
         echo "No password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)$/& sha512/g' "$l_authselect_file"
      fi
   done
}

authselect apply-changes
CIS_COMMANDS

setting 5.3.3.6.1 all review 'Ensure the operating system uses multifactor authentication for local access to accounts (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.6.3 all review 'Ensure the certificate of the user or group is mapped to the corresponding user or group in the "sssd.conf" file (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.4.1.9 all review 'Ensure existing passwords use FIPS 140-2 approved cryptographic hashing algorithm (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=()
   l_valid_shells="^($(awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   while IFS= read -r l_user; do
      while IFS= read -r l_fuser; do
         a_output2+=("  - User: \"$l_fuser\" password was not hashed using the sha512 hashing algorithm")
         if [ "$l_fuser" = "root" ]; then
            a_output2+=("    The root user needs a new password" \
            "    Either create a new password or lock the root account")
         else
            a_output2+=("    * Locking user: \"$l_fuser\"")
            passwd -l "$l_fuser"
         fi
      done < <(awk -F: '($1=="'"$l_user"'" && $2 !~ /^\!/ && $2 !~ /^!?\$6\$/) {print $1}' /etc/shadow)
   done < <(awk -v pat="$l_valid_shells" -F: '($(NF) ~ pat) {print $1}' /etc/passwd)
   if [ "${#a_output2[@]}" -le 0 ]; then
      printf '%s\n' "" "  - Remediation complete" "     No remediation required" ""
   else
      printf '%s\n' "" "${a_output2[@]}" ""
   fi
}
CIS_COMMANDS

setting 5.4.1.10 all review 'Ensure temporary accounts have been provisioned with an expiration date of 72 hours (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E `date -d "+3 days" +%Y-%m-%d` system_account_name
:
CIS_COMMANDS

setting 5.4.1.13 all review 'Ensure the maximum time period for existing passwords is restricted to 60 days (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -M 60 [user]
:
CIS_COMMANDS

setting 5.4.3.4 all review 'Ensure emergency accounts have been provisioned with an expiration date of 72 hours (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 5.4.3.5 all ready 'Ensure the account identifiers (individuals, groups, roles, and devices) are disabled after 35 days of inactivity (Automated)' '' <<'CIS_COMMANDS'
set -e
useradd -D -f 35
:
CIS_COMMANDS

setting 5.4.3.13 all review 'Ensure the operating system enables the user to initiate a session lock (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
tmux source-file /etc/tmux.conf
:
CIS_COMMANDS

setting 5.4.3.16 all review 'Ensure StopIdleSessionSec is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-logind
:
CIS_COMMANDS

setting 6.1.4 all review 'Ensure AIDE is configured to use cryptographic mechanisms to protect the integrity of audit tools (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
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

setting 6.2.2.3 all review 'Ensure all remote access methods are monitored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
! rpm -q rsyslog &>/dev/null && dnf install -y rsyslog

systemctl reload-or-restart rsyslog.service
:
CIS_COMMANDS

setting 6.2.2.10 all review 'Ensure rsyslog is configured to log cron events (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_svc running rsyslog.service
cis_svc enabled rsyslog.service
CIS_CHECK
setting 6.2.2.11 all ready 'Ensure the rsyslog service is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl start rsyslog.service
systemctl enable rsyslog.service
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_pkg present rsyslog-gnutls
CIS_CHECK
setting 6.2.2.12 all ready 'Ensure the operating system has the packages required for encrypting offloaded audit logs (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install -y rsyslog-gnutls
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0640 /var/log/messages
CIS_CHECK
setting 6.2.3.2 all ready 'Ensure /var/log/messages mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0640 /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log/messages
CIS_CHECK
setting 6.2.3.3 all ready 'Ensure /var/log/messages owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log/messages
CIS_CHECK
setting 6.2.3.4 all ready 'Ensure /var/log/messages group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp root /var/log/messages
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0755 /var/log
CIS_CHECK
setting 6.2.3.5 all ready 'Ensure /var/log is mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0755 /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner root '' /var/log
CIS_CHECK
setting 6.2.3.6 all ready 'Ensure /var/log owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /var/log
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' root /var/log
CIS_CHECK
setting 6.2.3.7 all ready 'Ensure /var/log group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp root /var/log
:
CIS_COMMANDS

setting 6.3.1.5 all review 'Ensure the operating system allocates a sufficient audit_backlog_limit to capture processes that start prior to the audit daemon (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="audit_backlog_limit=8192"
:
CIS_COMMANDS

setting 6.3.3.22 all review 'Ensure successful and unsuccessful attempts to use the su command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-priv_change" \
   >> /etc/audit/rules.d/50-privileged-priv_change.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.23 all review 'Ensure successful and unsuccessful attempts to use the sudo command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.24 all review 'Ensure successful and unsuccessful attempts to use the chsh command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.25 all review 'Ensure successful and unsuccessful attempts to use the crontab command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-crontab" \
   >> /etc/audit/rules.d/50-privileged-crontab.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.26 all review 'Ensure successful and unsuccessful attempts to use the gpasswd command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-gpasswd" \
   >> /etc/audit/rules.d/50-privileged-gpasswd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.27 all review 'Ensure successful and unsuccessful attempts to use the newgrp command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.28 all review 'Ensure successful and unsuccessful attempts to use the pam_timestamp_check command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-pam_timestamp_check" \
   >> /etc/audit/rules.d/50-privileged-pam_timestamp_check || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.29 all review 'Ensure successful and unsuccessful attempts to use the ssh-keysign command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; it can cut off remote access' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-ssh" \
   >> /etc/audit/rules.d/50-privileged-ssh.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.30 all review 'Ensure successful and unsuccessful attempts to use the unix_chkpwd command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.31 all review 'Ensure successful and unsuccessful attempts to use the setsebool command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.32 all review 'Ensure successful and unsuccessful attempts to use the userhelper command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.33 all review 'Ensure successful and unsuccessful attempts to use the setfiles command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.34 all review 'Ensure successful and unsuccessful attempts to use the semanage command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.35 all review 'Ensure successful and unsuccessful attempts to use the postqueue command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.36 all review 'Ensure successful and unsuccessful attempts to use the postdrop command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.37 all review 'Ensure successful and unsuccessful attempts to use the unix_update command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.38 all review 'Ensure successful and unsuccessful attempts to use the umount command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-mount" \
   >> /etc/audit/rules.d/50-privileged-mount.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.39 all review 'Ensure successful and unsuccessful attempts to use the mount command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-mount" \
   >> /etc/audit/rules.d/50-privileged-mount.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.40 all review 'Ensure successful and unsuccessful attempts to use the ssh-agent command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-ssh" \
   >> /etc/audit/rules.d/50-privileged-ssh.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.41 all review 'Ensure successful and unsuccessful attempts to use the passwd command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-passwd" \
   >> /etc/audit/rules.d/50-privileged-passwd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.42 all review 'Ensure successful and unsuccessful attempts to use the chage command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-chage" \
   >> /etc/audit/rules.d/50-privileged-chage.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.43 all review 'Ensure the audit system prevents unauthorized changes to logon UIDs (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
cis_add_lines /etc/audit/rules.d/98-oginuid-immutable.rules "--loginuid-immutable"

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.4.12 all review 'Ensure audit tools are mode 0755 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 6.3.4.13 all review 'Ensure the audit tools are owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [audit_tool]
:
CIS_COMMANDS

setting 6.3.4.14 all review 'Ensure audit tools are group owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [audit_tool]
:
CIS_COMMANDS

setting 6.3.4.15 all review 'Ensure the audit log file directories are mode 0700 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0700 [audit_log_directory]
:
CIS_COMMANDS

setting 6.3.4.16 all review 'Ensure the audit log file directory is owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [audit_log_directory]
:
CIS_COMMANDS

setting 6.3.4.17 all review 'Ensure audit log files group owner is root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [audit_log_directory]
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_mode 0600 /var/log/audit/audit.log
CIS_CHECK
setting 6.3.4.18 all ready 'Ensure audit log files are mode 0600 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0600 /var/log/audit/audit.log
:
CIS_COMMANDS

setting 7.1.14 all review 'Ensure there are no ".shosts" files on the operating system (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/.shosts
:
CIS_COMMANDS

setting 7.1.15 all ready 'Ensure there are no "shosts.equiv" files on the operating system (Automated)' '' <<'CIS_COMMANDS'
set -e
rm /etc/ssh/shosts.equiv
:
CIS_COMMANDS

setting 7.1.16 all review 'Ensure system-wide shared library directories have mode 755 or less permissive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 7.1.17 all review 'Ensure system-wide shared library directories must be owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [DIRECTORY]
:
CIS_COMMANDS

setting 7.1.18 all review 'Ensure the system-wide shared library directories are group-owned by root or a system account (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root <DIRECTORY>
:
CIS_COMMANDS

setting 7.1.21 all review 'Ensure local initialization files do not execute world- writable programs (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 <file>
:
CIS_COMMANDS

setting 7.1.22 all review 'Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are mode 0755 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [FILE]
:
CIS_COMMANDS

setting 7.1.23 all review 'Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [FILE]
:
CIS_COMMANDS

setting 7.1.24 all review 'Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are group-owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [FILE]
:
CIS_COMMANDS

setting 7.1.25 all review 'Ensure the system-wide shared library files are mode 0755 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [FILE]
:
CIS_COMMANDS

setting 7.1.26 all review 'Ensure the system-wide shared library files are owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [FILE]
:
CIS_COMMANDS

setting 7.1.27 all review 'Ensure the system-wide shared library files are group- owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [FILE]
:
CIS_COMMANDS

setting 7.2.11 all review 'Ensure all files and directories in the local interactive user home directory are group-owned by a group that the user is a member of (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp smithj /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 7.2.12 all review 'Ensure all files and directories in a local interactive user home directory are mode 0750 or more restrictive (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 7.2.13 all review 'Ensure all local initialization files are mode 0740 or more restrictive (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod g-wx,o-rwx /home/smithj/.<INIT_FILE>
:
CIS_COMMANDS

check_for <<'CIS_CHECK'
cis_owner '' users /home/smithj
CIS_CHECK
setting 7.2.14 all review 'Ensure local interactive user home directories group-owner is their primary GID (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj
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
