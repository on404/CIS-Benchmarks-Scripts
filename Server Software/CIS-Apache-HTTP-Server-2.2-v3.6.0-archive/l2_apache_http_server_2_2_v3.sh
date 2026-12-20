#!/usr/bin/env bash
# CIS Apache HTTP Server 2.2 Benchmark v3.6.0 (archived) - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_apache_http_server_2_2_v3.sh                          list the settings, change nothing
#   ./l2_apache_http_server_2_2_v3.sh --show                   list them with their commands
#   sudo ./l2_apache_http_server_2_2_v3.sh --apply             run every "ready" setting
#   sudo ./l2_apache_http_server_2_2_v3.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Apache HTTP Server 2.2, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_apache_http_server_2_2_v3-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=36; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.3 all review 'Ensure Apache Is Installed From the Appropriate Binaries (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
yum install httpd
:
CIS_COMMANDS

setting 2.2 all review 'Ensure the Log Config Module Is Enabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure
:
CIS_COMMANDS

setting 2.3 all review 'Ensure the WebDAV Modules Are Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure
:
CIS_COMMANDS

setting 2.4 all review 'Ensure the Status Module Is Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure --disable-status
:
CIS_COMMANDS

setting 2.5 all review 'Ensure the Autoindex Module Is Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure -disable-autoindex
:
CIS_COMMANDS

setting 2.6 all review 'Ensure the Proxy Modules Are Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure
:
CIS_COMMANDS

setting 2.7 all review 'Ensure the User Directories Module Is Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure --disable-userdir
:
CIS_COMMANDS

setting 2.8 all review 'Ensure the Info Module Is Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD/httpd-2.2.22
./configure
:
CIS_COMMANDS

setting 2.9 all review 'Ensure the Basic and Digest Authentication Modules are Disabled (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
cd $DOWNLOAD_HTTPD
./configure
:
CIS_COMMANDS

setting 3.1 all review 'Ensure the Apache Web Server Runs As a Non-Root User (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
groupadd -r apache
useradd apache -r -g apache -d /var/www -s /sbin/nologin
:
CIS_COMMANDS

setting 3.2 all ready 'Ensure the Apache User Account Has an Invalid Shell (Scored)' '' <<'CIS_COMMANDS'
set -e
chsh -s /sbin/nologin apache
:
CIS_COMMANDS

setting 3.3 all review 'Ensure the Apache User Account Is Locked (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l apache
:
CIS_COMMANDS

setting 3.4 all review 'Ensure Apache Directories and Files Are Owned By Root (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chown -R root $APACHE_PREFIX
:
CIS_COMMANDS

setting 3.5 all review 'Ensure the Group Is Set Correctly on Apache Directories and Files (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chgrp -R root $APACHE_PREFIX
:
CIS_COMMANDS

setting 3.6 all review 'Ensure Other Write Access on Apache Directories and Files Is Restricted (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chmod -R o-w $APACHE_PREFIX
:
CIS_COMMANDS

setting 3.7 all ready 'Ensure the Core Dump Directory Is Secured (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:apache /var/log/httpd

chmod o-rwx /var/log/httpd
:
CIS_COMMANDS

setting 3.11 all review 'Ensure Group Write Access for the Apache Directories and Files Is Properly Restricted (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chmod -R g-w $APACHE_PREFIX
:
CIS_COMMANDS

setting 3.12 all review 'Ensure Group Write Access for the Document Root Directories and Files Is Properly Restricted (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
find -L $DOCROOT -group $GRP -perm /g=w -print | xargs chmod g-w
:
CIS_COMMANDS

setting 3.13 all review 'Ensure Access to Special Purpose Application Writable Directories is Properly Restricted (Not Scored)' 'CIS marks it as Manual; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chown root $WR_DIR

chmod o-w $WR_DIR
:
CIS_COMMANDS

setting 5.4 all review 'Ensure Default HTML Content Is Removed (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows; it uses example details, such as a company name or email, to replace with your own; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
#
# This configuration file enables the default "Welcome"
page if there is no default index page present for
the root URL. To disable the Welcome page, comment
out all the lines below.
#
##<LocationMatch "^/+$">
##     Options -Indexes
##     ErrorDocument 403 /error/noindex.html
##</LocationMatch>

yum erase httpd-manual

#
# Allow server status reports generated by mod_status,
with the URL of http://servername/server-status
# Change the ".example.com" to match your domain to enable.
#
##<Location /server-status>
##     SetHandler server-status
##     Order deny,allow
##     Deny from all
##     Allow from .example.com
##</Location>

#
# Allow remote server configuration reports, with the URL of
http://servername/server-info (requires that mod_info.c be loaded).
# Change the ".example.com" to match your domain to enable.
#
##<Location /server-info>
##     SetHandler server-info
##     Order deny,allow
##     Deny from all
##     Allow from .example.com
##</Location>

# This will allow remote server configuration reports, with the URL of
http://servername/perl-status
# Change the ".example.com" to match your domain to enable.
#
##<Location /perl-status>
##     SetHandler perl-script
##     PerlResponseHandler Apache2::Status
##     Order deny,allow
##     Deny from all
##     Allow from .example.com
##</Location>
:
CIS_COMMANDS

setting 5.5 all review 'Ensure the Default CGI Content printenv Script Is Removed (Scored)' 'it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
rm $APACHE_PREFIX/cgi-bin/printenv
:
CIS_COMMANDS

setting 5.6 all review 'Ensure the Default CGI Content test-cgi Script Is Removed (Scored)' 'it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
rm $APACHE_PREFIX/cgi-bin/test-cgi
:
CIS_COMMANDS

setting 5.7 all review 'Ensure HTTP Request Methods Are Restricted (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
Limit HTTP methods to standard methods. Note: Does not limit TRACE <LimitExcept GET POST OPTIONS>
    Deny from all
</LimitExcept>
:
CIS_COMMANDS

setting 5.11 all review 'Ensure Access to Inappropriate File Extensions Is Restricted (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
find */htdocs -type f -name '*.*' | awk -F. '{print $NF }' | sort -u

# Block all files by default, unless specifically allowed.
<FilesMatch "^.*$">
    Order Deny,Allow
    Deny from all
</FilesMatch>

# Allow files with specifically approved file extensions
# Such as (css, htm; html; js; pdf; txt; xml; xsl; ...),
images (gif; ico; jpeg; jpg; png; ...), multimedia
<FilesMatch "^.*\.(css|html?|js|pdf|txt|xml|xsl|gif|ico|jpe?g|png)$">
    Order Deny,Allow
    Allow from all
</FilesMatch>
:
CIS_COMMANDS

setting 6.4 all review 'Ensure Log Storage and Rotation Is Configured Correctly (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rotate log files weekly
weekly
keep 1 year of logs
rotate 52
:
CIS_COMMANDS

setting 7.1 all review 'Ensure mod_ssl and/or mod_nss Is Installed (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
./configure --with-included-apr --with-ssl=$OPENSSL_DIR --enable-ssl

yum install mod_ssl
:
CIS_COMMANDS

setting 7.2 all review 'Ensure a Valid Trusted Certificate Is Installed (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
cd /etc/pki/tls/certs
umask 077
openssl genrsa -aes128 2048 > example.com.key
Generating RSA private key, 2048 bit long modulus
...+++
............+++
e is 65537 (0x10001)
Enter pass phrase:
Verifying - Enter pass phrase:

cp /etc/ssl/openssl.cnf ex1.cnf>

openssl req -new -config ex2.cnf -out example.com.csr -key example.com.key
Enter pass phrase for example.com.key:
You are about to be asked to enter information that will be incorporated
into your certificate request.
What you are about to enter is what is called a Distinguished Name or a DN.
There are quite a few fields but you can leave some blank
For some fields there will be a default value,
If you enter '.', the field will be left blank.
-----
Country Name (2 letter code) [GB]:
State or Province Name (full name) [Scotland]:
Locality Name (eg, city) [Glasgow]:
Organization Name (eg, company) [Example Company Ltd]:
Organizational Unit Name (eg, section) [ICT]:
Common Name (e.g. server FQDN or YOUR name) [www.example.com]:

openssl req -in ex2.csr -text | more
Certificate Request:
    Data:
        Version: 1 (0x0)
        Subject: C = GB, ST = Scotland, L = Glasgow, O = Example Company Ltd, OU = ICT, CN = www.example.com
        Subject Public Key Info:
            Public Key Algorithm: rsaEncryption
                Public-Key: (2048 bit)
                Modulus:
                    00:cb:c2:7a:04:13:19:7a:c0:74:00:63:dd:e9:6e:
                    . . .  <snip> . . .
                    3a:9d:aa:50:09:4a:40:48:b4:e2:24:ef:fa:7b:42:
                    a4:33
                Exponent: 65537 (0x10001)
        Attributes:
        Requested Extensions:
            X509v3 Subject Alternative Name:
              DNS:www.example.com, DNS:example.com, DNS:app.example.com, DNS:ws.example.com
            X509v3 Basic Constraints:
                CA:FALSE
            X509v3 Key Usage:
                Digital Signature, Non Repudiation, Key Encipherment
    Signature Algorithm: sha256WithRSAEncryption
         73:f0:e3:90:a7:ab:01:e4:7f:12:19:b7:6a:dd:be:4e:5c:f1:
         . . .

mv www.example.com.key /etc/ssl/private/

cd /etc/ssl/private/
umask 077
openssl rsa -in www.example.com.key -out www.example.com.key.clear

SSLCertificateFile /etc/ssl/certs/example.com.crt SSLCertificateKeyFile /etc/ssl/private/example.com.key
Default CA file, can be replaced with your CA certificate. SSLCertificateChainFile /etc/ssl/certs/server-chain.crt
:
CIS_COMMANDS

setting 7.10 all review 'Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
openssl version
OpenSSL 1.1.1a  20 Nov 2018
### _(Add TLSv1.3 to the SSLProtocol directive)_
httpd -t
Syntax OK
:
CIS_COMMANDS

setting 8.3 all review 'Ensure All Default Apache Content Is Removed (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
# Fancy directory listings
#Include conf/extra/httpd-autoindex.conf

# We include the /icons/ alias for FancyIndexed directory listings. If
you do not use FancyIndexing, you may comment this out.
#
#Alias /icons/ "/var/www/icons/"
#<Directory "/var/www/icons">
Options Indexes MultiViews FollowSymLinks
AllowOverride None
# Order allow,deny
# Allow from all
#</Directory>
:
CIS_COMMANDS

setting 11.1 all review 'Ensure SELinux Is Enabled in Enforcing Mode (Scored)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
setenforce 1
:
CIS_COMMANDS

setting 11.2 all review 'Ensure Apache Processes Run in the httpd_t Confined Context (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
ls -alZ /usr/sbin/httpd /usr/sbin/httpd.* /usr/sbin/apachectl
-rwxr-xr-x. root root system_u:object_r:initrc_exec_t:s0 /usr/sbin/apachectl -rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd -rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.worker
-rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.event

chcon -t initrc_exec_t /usr/sbin/apachectl
chcon -t httpd_exec_t /usr/sbin/httpd /usr/sbin/httpd.*

### Check the Policy
semanage fcontext -l | fgrep 'apachectl'
/usr/sbin/apachectl regular file system_u:object_r:initrc_exec_t:s0
semanage fcontext -l | fgrep '/usr/sbin/httpd'
/usr/sbin/httpd regular file system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.worker regular file system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.event regular file system_u:object_r:httpd_exec_t:s0
### Add to the policy, if not present
semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd'
semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd.worker'
semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd.event'
semanage fcontext -f -- -a -t initrc_exec_t /usr/sbin/apachectl
### Restore the file labeling accord to the SELinux policy
restorecon -v /usr/sbin/httpd /usr/sbin/httpd.* /usr/sbin/apachectl
:
CIS_COMMANDS

setting 11.3 all ready 'Ensure the httpd_t Type Is Not in Permissive Mode (Scored)' '' <<'CIS_COMMANDS'
set -e
semanage permissive -d httpd_t
:
CIS_COMMANDS

setting 11.4 all review 'Ensure Only the Necessary SELinux Booleans Are Enabled (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
setsebool -P httpd_enable_cgi off
getsebool httpd_enable_cgi
httpd_enable_cgi --> off
:
CIS_COMMANDS

setting 12.1 all review 'Ensure the AppArmor Framework Is Enabled (Scored)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
apt-get install apparmor
apt-get install libapache2-mod-apparmor

/etc/init.d/apparmor start
:
CIS_COMMANDS

setting 12.2 all review 'Ensure the Apache AppArmor Profile Is Configured Properly (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service apache2 stop

aa-autodep apache2
Writing updated profile for /usr/sbin/apache2.

aa-complain apache2
Setting /usr/sbin/apache2 to complain mode.

service apache2 start

aa-logprof

apparmor_parser -r /etc/apparmor.d/usr.sbin.apache2

tail -f /var/log/syslog

aa-enforce /usr/sbin/apache2
/etc/init.d/apparmor reload
:
CIS_COMMANDS

setting 12.3 all review 'Ensure the Apache AppArmor Profile Is in Enforce Mode (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
aa-enforce apache2
Setting /usr/sbin/apache2 to enforce mode.

service apache2 stop
 * Stopping web server apache2
service apache2 status
 * apache2 is not running

service apache2 start
 * Starting web server apache2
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
