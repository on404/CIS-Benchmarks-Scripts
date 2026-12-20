#!/usr/bin/env bash
# CIS NGINX Benchmark v3.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_nginx_v3.sh                          list the settings, change nothing
#   ./l1_nginx_v3.sh --show                   list them with their commands
#   sudo ./l1_nginx_v3.sh --apply             run every "ready" setting
#   sudo ./l1_nginx_v3.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for NGINX, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_nginx_v3-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=16; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2.2 all review 'Sicherstellen, dass das neueste Softwarepaket installiert ist. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
dnf update nginx -y
:
CIS_COMMANDS

setting 2.2.1 all review 'Sicherstellen, dass NGINX unter einem unprivilegierten, dedizierten Systemkonto ausgeführt wird (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -r -d /var/cache/nginx -s /sbin/nologin nginx

usermod -s /sbin/nologin nginx
usermod -L nginx
:
CIS_COMMANDS

setting 2.2.3 all review 'Sicherstellen, dass das NGINX-Systemkonto eine ungültige Shell aufweist (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s /sbin/nologin nginx
:
CIS_COMMANDS

setting 2.3.1 all review 'Sicherstellen, dass NGINX-Verzeichnisse und -Dateien root gehören (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown -R root:root /etc/nginx
:
CIS_COMMANDS

setting 2.3.2 all review 'Sicherstellen, dass der Zugriff auf NGINX-Verzeichnisse und -Dateien eingeschränkt ist (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/nginx -type d -exec chmod 750 {} +

find /etc/nginx -type f -exec chmod 640 {} +
:
CIS_COMMANDS

setting 2.3.3 all review 'Sicherstellen, dass die NGINX-Prozess-ID-Datei (`PID`) abgesichert ist (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown root:root /run/nginx.pid
chmod 644       /run/nginx.pid
:
CIS_COMMANDS

setting 2.5.3 all review 'Sicherstellen, dass das Bereitstellen versteckter Dateien deaktiviert ist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
Let's-Encrypt-Validierung erlauben (muss vor der Deny-Regel stehen)
location ^~ /.well-known/acme-challenge/ {
    allow all;
    default_type "text/plain";
}
# Zugriff auf alle anderen versteckten Dateien verweigern
location ~ /\. {
    deny all;
    return 404;
}
:
CIS_COMMANDS

setting 3.3 all review 'Sicherstellen, dass Error-Logging aktiviert und auf den Log- Level `info` gesetzt ist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
# Fehler mit dem Level 'notice' in eine bestimmte Datei protokollieren
error_log /var/log/nginx/error.log notice;
http {
    # ...
}
:
CIS_COMMANDS

setting 4.1.2 all review 'Sicherstellen, dass ein vertrauenswürdiges Zertifikat und eine Vertrauenskette installiert sind (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
openssl req -new -newkey rsa:4096 -keyout nginx.key -out nginx.csr

sudo systemctl restart nginx
:
CIS_COMMANDS

setting 4.1.3 all review 'Sicherstellen, dass die Berechtigungen privater Schlüssel eingeschränkt sind (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/nginx/ -name '*.key' -exec chmod u-wx,go-rwx {} +
:
CIS_COMMANDS

setting 4.1.4 all review 'Sicherstellen, dass nur moderne TLS-Protokolle verwendet werden (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sed -i "s/ssl_protocols[^;]*;/ssl_protocols TLSv1.3;/" /etc/nginx/nginx.conf

sed -i "s/proxy_ssl_protocols[^;]*;/proxy_ssl_protocols TLSv1.3;/" /etc/nginx/nginx.conf
:
CIS_COMMANDS

setting 4.1.7 all review 'Sicherstellen, dass Online Certificate Status Protocol (OCSP)-Stapling aktiviert ist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
# Beispiel für einen server-Block
server {
    # ... andere Direktiven ...
    # OCSP Stapling
    ssl_stapling             on;
    ssl_stapling_verify      on;
    # Pfad zur Zertifikatskette (Root CA + Intermediates) für die Verifizierung
    ssl_trusted_certificate  /etc/nginx/ssl/full_chain.pem;
    # DNS-Resolver, damit NGINX den OCSP-Server der CA abfragen kann
    resolver                 8.8.8.8  1.1.1.1  valid=300s;
}
:
CIS_COMMANDS

setting 4.1.8 all review 'Sicherstellen, dass HTTP Strict Transport Security (HSTS) aktiviert ist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
# Test mit 5 Minuten
add_header Strict-Transport-Security "max-age=300; includeSubDomains" always;

Auf 1 Woche erhöhen
add_header Strict-Transport-Security "max-age=604800; includeSubDomains" always;

Finale Konfiguration (2 Jahre)
add_header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload" always;
:
CIS_COMMANDS

setting 4.1.9 all review 'Sicherstellen, dass Upstream-Server-Traffic mit einem Client-Zertifikat authentifiziert wird (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
CA-Schlüssel erstellen
openssl genrsa -out my-ca.key 4096
CA-Zertifikat erstellen
openssl req -x509 -new -nodes -key my-ca.key -sha256 -days 3650 -out my-ca.crt

# In der Konfiguration des Upstream-Servers
server {
    listen 443 ssl;
    # ... other ssl directives ...
    ssl_client_certificate  /path/to/my-ca.crt; # Die CA für die Verifizierung
    ssl_verify_client on;                       # Ein gültiges Clientzertifikat erfordern
}

Einen Schlüssel für den NGINX-Proxy erstellen
openssl genrsa -out      nginx-client.key 4096
CSR erstellen
openssl req    -new -key nginx-client.key -out nginx-client.csr

openssl x509  -req -in nginx-client.csr -CA my-ca.crt -CAkey my-ca.key -CAcreateserial -out nginx-client.crt -days 365

In Ihrem Reverse-Proxy-Location-Block
location /api/ {
    proxy_pass                 https://your-upstream-server;
    # Dieses Client-Zertifikat dem Upstream präsentieren
    proxy_ssl_certificate     /etc/nginx/ssl/nginx-client.crt;
    proxy_ssl_certificate_key /etc/nginx/ssl/nginx-client.key;
}
:
CIS_COMMANDS

setting 4.1.11 all review 'Sicherstellen, dass Secure Session Resumption aktiviert ist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
ENTFERNEN Sie diese Zeile aus Ihrer Konfiguration:
ssl_session_tickets off;
ODER, wenn Sie explizit sein möchten, stellen Sie sicher, dass sie auf ON gesetzt ist (optional):
ssl_session_tickets  on;
:
CIS_COMMANDS

setting 5.2.3 all review 'Sicherstellen, dass die maximale Puffergröße für URIs definiert ist (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
ENTFERNEN SIE DIESE ZEILE, falls sie ohne guten Grund vorhanden ist: large_client_header_buffers 2 1k;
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
