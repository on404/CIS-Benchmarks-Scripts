#!/usr/bin/env bash
# CIS MCP Server Benchmark v1.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_mcp_server_v1.sh                          list the settings, change nothing
#   ./l1_mcp_server_v1.sh --show                   list them with their commands
#   sudo ./l1_mcp_server_v1.sh --apply             run every "ready" setting
#   sudo ./l1_mcp_server_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
need() { [ -n "$2" ] || { echo "$1 needs a value"; exit 2; }; }
while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --show) SHOW=1 ;;
        --force) FORCE=1 ;;
        --profile) need "$1" "$2"; PROFILE="$2"; shift ;;
        --only) need "$1" "$2"; ONLY="$ONLY$2 "; shift ;;
        --skip) need "$1" "$2"; SKIP="$SKIP$2 "; shift ;;
        -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
        *) echo "Unknown option: $1 (see --help)"; exit 2 ;;
    esac
    shift
done
case "$PROFILE" in ""|server|workstation|master|worker|edge) ;; *) echo "--profile must be server, workstation, master, worker or edge"; exit 2 ;; esac

if [ "$APPLY" = 1 ]; then
    [ "$NEED_ROOT" = 0 ] || [ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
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
        echo "This script is for MCP Server, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_mcp_server_v1-$(date +%Y%m%d-%H%M%S).log"
    WORK="${TMPDIR:-/tmp}/cis-$$-$RANDOM$RANDOM"
    (umask 077; mkdir "$WORK" && mkdir "$WORK/empty") || exit 1
    TMP="$WORK/commands"
    # Package managers must not stop to ask a question
    export DEBIAN_FRONTEND=noninteractive
    apt() { command apt-get -y "$@"; }; apt-get() { command apt-get -y "$@"; }
    dnf() { command dnf -y "$@"; }; yum() { command yum -y "$@"; }
    zypper() { command zypper --non-interactive "$@"; }
    export -f apt apt-get dnf yum zypper
    trap 'rm -rf "$WORK"' EXIT
fi
done_count=0; failed=0; review=0; other=0; ready=0

TOTAL=5; seen=0; LIVE=0; CLEAR=""; COLS=80
if [ "$APPLY" = 1 ] && [ -t 1 ]; then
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

# setting ID ROLE STATE TITLE REASON, with the commands on standard input
setting() {
    local id="$1" role="$2" state="$3" title="$4" reason="$5" code chosen=0
    code=$(cat)
    progress "$id $title"
    seen=$((seen + 1))
    case "$SKIP" in *" $id "*) return ;; esac
    if [ "$ONLY" != " " ]; then
        case "$ONLY" in *" $id "*) chosen=1 ;; *) return ;; esac
    fi
    if [ "$role" != all ] && [ "$role" != "$PROFILE" ]; then
        other=$((other + 1))
        [ "$PROFILE" ] || say "[$role only] $id $title (choose with --profile)"
        return
    fi
    if [ "$APPLY" = 0 ]; then
        if [ "$state" = ready ]; then ready=$((ready + 1)); else review=$((review + 1)); fi
        say "[$state] $id $title${reason:+ - $reason}"
        [ "$SHOW" = 1 ] && printf '%s\n' "$code" | sed 's/^/      /'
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
        done_count=$((done_count + 1)); say "[done] $id $title"
    else
        failed=$((failed + 1)); say "[failed] $id $title - $(grep . "$WORK/output" | tail -n 1 | cut -c1-150)"
    fi
    cat "$WORK/output" >> "$LOG"
}

setting 1.2 all review 'Ensure server capability baseline is established and documented (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
MCP_URL="https://<SERVER_URL>/mcp" BASELINE="<BASELINE_DIR>/<SERVER>.capabilities.json"
mkdir -p "$(dirname "$BASELINE")"
LEAF='(paths(type | IN("string","number","boolean","null")), paths(type == "object" and length == 0), paths(type == "array" and length == 0)) as $p | $p | tojson'
resp=$(curl -sS --connect-timeout 5 --max-time 20 -X POST "$MCP_URL" \
 -H 'Content-Type: application/json' \
 -H 'Accept: application/json, text/event-stream' \
 -H 'MCP-Protocol-Version: 2026-07-28' \
 -H 'Mcp-Method: server/discover' \
 -d '{"jsonrpc":"2.0","id":1,"method":"server/discover","params":{"_meta": {"io.modelcontextprotocol/protocolVersion":"2026-07-28","io.modelcontextprotocol/clientInfo":{"name":"cis-benchmark-audit","version":"1.0"},"io.modelcontextprotocol/clientCapabilities":{}}}}') json="$resp"
printf '%s' "$json" | jq -e . >/dev/null 2>&1 || json=$(printf '%s' "$resp" | sed -n 's/^data: //p' | head -n1)
if [ -z "$resp" ]; then
 echo "ERROR: no response from the MCP endpoint, baseline not written"
elif ! printf '%s' "$json" | jq -e . >/dev/null 2>&1; then
 echo "ERROR: response body is not JSON, baseline not written"
elif printf '%s' "$json" | jq -e 'has("error")' >/dev/null 2>&1; then
 echo "ERROR: server/discover rejected with code $(printf '%s' "$json" | jq -r '.error.code'), baseline not written"
elif ! printf '%s' "$json" | jq -e '.result.capabilities | type == "object"' >/dev/null 2>&1; then
 echo "ERROR: no capability object retrieved, baseline not written"
else
 n=$(printf '%s' "$json" | jq -r ".result.capabilities | $LEAF" | grep -c .)
 if [ "$n" -eq 0 ]; then
  echo "ERROR: the server advertises an empty capability set, baseline not written. If an empty set is the approved configuration, record it deliberately by writing {} to $BASELINE under change control"
 else
  printf '%s' "$json" | jq -S '.result.capabilities' > "$BASELINE"
  echo "captured $n capability entries to $BASELINE"
 fi
fi
:
CIS_COMMANDS

setting 1.4 all review 'Ensure MCP client and server identity metadata is captured and validated against the asset inventory (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
REGDIR="<REGISTRY_DIR>"
REG="$REGDIR/approved_identities.txt" CREG="$REGDIR/approved_client_identities.txt"
mkdir -p "$REGDIR"
missing=""
[ -s "$REG" ] || missing="$missing $REG"
[ -s "$CREG" ] || missing="$missing $CREG"
if [ -n "$missing" ]; then
 echo "ERROR: no registry export at$missing, export the approved server and client identities from the enterprise MCP registry before running the audit"
else
 sbad=$(tr -d '\r' < "$REG" | grep -vcE '^[^|]+\|[^|]+$')
 cbad=$(tr -d '\r' < "$CREG" | grep -vcE '^[^|]+\|[^|]+$')
 if ! [ "$sbad" -ge 0 ] 2>/dev/null || ! [ "$cbad" -ge 0 ] 2>/dev/null; then
  echo "ERROR: registry exports could not be read under $REGDIR"
 elif [ "$sbad" -gt 0 ] || [ "$cbad" -gt 0 ]; then
  tr -d '\r' < "$REG" | grep -nvE '^[^|]+\|[^|]+$' | sed 's/^/malformed server line /'
  tr -d '\r' < "$CREG" | grep -nvE '^[^|]+\|[^|]+$' | sed 's/^/malformed client line /'
  echo "FAIL: $((sbad + cbad)) lines in the registry exports are not in name|version form"
 else
  echo "PASS: $(tr -d '\r' < "$REG" | grep -c .) approved server and $(tr -d '\r' < "$CREG" | grep -c .) approved client identities recorded in name|version form"
 fi
fi
:
CIS_COMMANDS

setting 2.1 all review 'Ensure stdio is preferred for local, single-user servers (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
MCP_UNIT="${MCP_UNIT:-<MCP_UNIT>}"
sudo systemctl restart "$MCP_UNIT" || {
 echo "ERROR: service restart failed for $MCP_UNIT"
 exit 1
}
if ! systemctl is-active --quiet "$MCP_UNIT"; then
 echo "ERROR: $MCP_UNIT is not active after restart"
 exit 1
fi
pid=$(systemctl show -p MainPID --value "$MCP_UNIT" 2>/dev/null)
if [ -z "$pid" ] || [ "$pid" -le 0 ] 2>/dev/null; then
 echo "ERROR: $MCP_UNIT has no active MainPID, cannot attribute the listener check"
 exit 1
fi
if ss -ltnp 2>/dev/null | grep -q "pid=$pid,"; then
 echo "FAIL: a TCP listener is owned by the MCP server process"
else
 echo "PASS: no TCP listener is owned by the MCP server process"
fi
:
CIS_COMMANDS

setting 4.2.1 all review 'Ensure filesystem scope is restricted to least privilege and enforced by OS-level controls (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
setfacl -R -m u:<MCP_SERVICE_ACCOUNT>:rX <WORK_DIR>
setfacl -R -d -m u:<MCP_SERVICE_ACCOUNT>:rX <WORK_DIR>
setfacl -R -m u:<MCP_SERVICE_ACCOUNT>:--- <SENSITIVE_DIR>
:
CIS_COMMANDS

setting 9.2 all review 'Ensure the MCP server process is confined to its working set by OS-level kernel-enforced controls (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
SVC_ACCT="<MCP_SERVICE_ACCOUNT>"
WORK_DIR="<MCP_WORK_DIR>"
SENSITIVE_DIR="<SENSITIVE_DIR>"
sudo setfacl -R -m u:"$SVC_ACCT":rX "$WORK_DIR"
sudo setfacl -R -m u:"$SVC_ACCT":--- "$SENSITIVE_DIR"
:
CIS_COMMANDS


progress "finished"
echo
if [ "$APPLY" = 1 ]; then
    echo "$done_count done, $failed failed, $review left to review, $other for another profile. Log: $LOG"
    [ "$failed" = 0 ]
else
    echo "$ready ready, $review to review, $other for another profile. Nothing was changed."
fi
