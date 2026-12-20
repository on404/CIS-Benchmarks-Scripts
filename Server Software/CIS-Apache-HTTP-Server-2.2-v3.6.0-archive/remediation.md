# Remediation steps - CIS Apache HTTP Server 2.2 Benchmark v3.6.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.2 Ensure the Server Is Not a Multi-Use System (Not Scored)

Level: L2 , L1

Leverage the package or services manager for your OS to uninstall or disable all unneeded
services. On Red Hat systems, the following will disable a given service:

```text
chkconfig <servicename> off
```

## 1.3 Ensure Apache Is Installed From the Appropriate Binaries (Not Scored)

Level: L1 , L2

Installation depends on the operating system platform. For a source build, consult the
Apache 2.2 documentation on compiling and installing
http://httpd.apache.org/docs/2.2/install.html. For Red Hat Enterprise Linux 5, the
following yum command could be used:

```text
# yum install httpd
```

## 2.1 Ensure Only Necessary Authentication and Authorization Modules Are Enabled (Not Scored)

Level: L1 , L2

Consult Apache module documentation for descriptions of each module in order to
determine the necessary modules for the specific installation. The unnecessary static
compiled modules are disabled through compile time configuration options. The
dynamically loaded modules are disabled by commenting out or removing the LoadModule
directive from the Apache configuration files (typically httpd.conf). Some modules may be
separate packages and may be removed.

## 2.2 Ensure the Log Config Module Is Enabled (Scored)

Level: L1 , L2

Perform either one of the following:
• For source builds with static modules, run the Apache ./configure script without
including the --disable-log-config script options.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure
```

• For dynamically loaded modules, add or modify the LoadModule directive so that it is
present in the Apache configuration as below and not commented out:

```text
LoadModule log_config_module modules/mod_log_config.so
```

## 2.3 Ensure the WebDAV Modules Are Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the WebDAV modules:
1. For source builds with static modules, run the Apache ./configure script without
including mod_dav and mod_dav_fs in the --enable-modules=configure script
options.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure
```

2. For dynamically loaded modules, comment out or remove the LoadModule directive
for the mod_dav and mod_dav_fs modules from the httpd.conf file.

```text
##LoadModule dav_module modules/mod_dav.so
##LoadModule dav_fs_module modules/mod_dav_fs.so
```

## 2.4 Ensure the Status Module Is Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the mod_status module:
1. For source builds with static modules, run the Apache ./configure script with the -
-disable-status configure script options.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure --disable-status
```

2. For dynamically loaded modules, comment out or remove the LoadModule directive
for the mod_status module from the httpd.conf file.

```text
##LoadModule status_module modules/mod_status.so
```

## 2.5 Ensure the Autoindex Module Is Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the mod_autoindex module:
1. For source builds with static modules, run the Apache ./configure script with the -
-disable-autoindex configure script options.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure -disable-autoindex
```

2. For dynamically loaded modules, comment out or remove the LoadModule directive
for the mod_autoindex module from the httpd.conf file.

```text
## LoadModule autoindex_module modules/mod_autoindex.so
```

## 2.6 Ensure the Proxy Modules Are Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the proxy modules:
1. For source builds with static modules, run the Apache ./configure script without
including the mod_proxy and all other proxy modules in the --enable-
modules=configure script options.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure
```

2. For dynamically loaded modules, comment out or remove the LoadModule directive
for the mod_proxy module and all other proxy modules from the httpd.conf file.

```text
##LoadModule proxy_module modules/mod_proxy.so
##LoadModule proxy_balancer_module modules/mod_proxy_balancer.so
##LoadModule proxy_ftp_module modules/mod_proxy_ftp.so
##LoadModule proxy_http_module modules/mod_proxy_http.so
##LoadModule proxy_connect_module modules/mod_proxy_connect.so
##LoadModule proxy_ajp_module modules/mod_proxy_ajp.so
```

## 2.7 Ensure the User Directories Module Is Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the user directories module:
1. For source builds with static modules, run the Apache ./configure script with the -
-disable-userdir configure script option.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure --disable-userdir
```

2. For dynamically loaded modules, comment out or remove the LoadModule directive
for the mod_userdir module from the httpd.conf file.

```text
##LoadModule userdir_module modules/mod_userdir.so
```

## 2.8 Ensure the Info Module Is Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the mod_info module:
1. For source builds with static modules, run the Apache ./configure script without
including mod_info in the --enable-modules= configure script options.

```text
$ cd $DOWNLOAD/httpd-2.2.22
$ ./configure
```

2. For dynamically loaded modules, comment out or remove the LoadModule directive
for the mod_info module from the httpd.conf file.

```text
##LoadModule info_module modules/mod_info.so
```

## 2.9 Ensure the Basic and Digest Authentication Modules are Disabled (Scored)

Level: L1 , L2

Perform either one of the following to disable the HTTP Basic or HTTP Digest
authentication modules:
1. For source builds with static modules run the Apache ./configure script without
including the mod_auth_basic, and mod_auth_digest in the --enable-
modules=configure script options.

```text
$ cd $DOWNLOAD_HTTPD
$ ./configure
```

2. For dynamically loaded modules comment out or remove the LoadModule directive
for mod_auth_basic, and mod_auth_digest modules from the httpd.conf file.

```text
##LoadModule mod_auth_basic modules/mod_auth_basic.so
##LoadModule mod_auth_digest modules/mod_auth_digest.so
```

## 3.1 Ensure the Apache Web Server Runs As a Non-Root User (Scored)

Level: L1 , L2

Perform the following:
1. If the Apache user and group do not already exist, create the account and group as a
unique system account:

```text
# groupadd -r apache
# useradd apache -r -g apache -d /var/www -s /sbin/nologin
```

2. Configure the Apache user and group in the Apache configuration file httpd.conf:

```text
User apache
Group apache
```

## 3.2 Ensure the Apache User Account Has an Invalid Shell (Scored)

Level: L1 , L2

Change the apache account to use the nologin shell or an invalid shell such as /dev/null:

```text
# chsh -s /sbin/nologin apache
```

## 3.3 Ensure the Apache User Account Is Locked (Scored)

Level: L1 , L2

Use the passwd command to lock the apache account:

```text
# passwd -l apache
```

Notes:
The default user account, daemon, is locked by default.

## 3.4 Ensure Apache Directories and Files Are Owned By Root (Scored)

Level: L1 , L2

Perform the following:
Set ownership on the $APACHE_PREFIX directories such as /usr/local/apache2:

```text
$ chown -R root $APACHE_PREFIX
```

## 3.5 Ensure the Group Is Set Correctly on Apache Directories and Files (Scored)

Level: L1 , L2

Perform the following:
Set the group on the $APACHE_PREFIX directories, such as /usr/local/apache2:

```text
$ chgrp -R root $APACHE_PREFIX
```

## 3.6 Ensure Other Write Access on Apache Directories and Files Is Restricted (Scored)

Level: L1 , L2

Perform the following to remove other write access on the $APACHE_PREFIX directories:

```text
# chmod -R o-w $APACHE_PREFIX
```

## 3.7 Ensure the Core Dump Directory Is Secured (Scored)

Level: L1 , L2

Either remove the CoreDumpDirectory directive from the Apache configuration files, or
make the configured directory meet the following requirements:
1. Not within the Apache web document root ($APACHE_PREFIX/htdocs)
2. Owned by root and has a group ownership of the Apache group (as defined via the
Group directive)

```text
# chown root:apache /var/log/httpd
```

3. Has no read-write-search access permission for other users

```text
# chmod o-rwx /var/log/httpd
```

## 3.8 Ensure the Lock File Is Secured (Scored)

Level: L1 , L2

Perform these steps to properly secure the lock file:
1. Find the directory in which the LockFile would be created. The default value is the
ServerRoot/logs directory.
2. Modify the directory for the LockFile so it is not within the Apache DocumentRoot
and so it is on a locally mounted hard drive rather than an NFS mounted file system.
3. Change the ownership and group of the directory to be root:root.
4. Change the permissions on the directory so it is only writable by root, or the user
under which apache initially starts up (default is root).

## 3.9 Ensure the Pid File Is Secured (Scored)

Level: L1 , L2

Perform these steps to secure the pid file:
1. Find the directory in which the PidFile would be created. The default value is the
ServerRoot/logs directory.
2. Modify the directory if it is within the Apache DocumentRoot.
3. Change the ownership and group of the directory to be root:root.
4. Change the permissions for the directory so it is only writable by root, or the user
under which apache initially starts up (default is root).

## 3.10 Ensure the ScoreBoard File Is Secured (Scored)

Level: L1 , L2

Perform the following steps to secure the ScoreBoard file:
1. Check to see if the ScoreBoardFile is specified in any of the Apache configuration
files. If it is not present, no changes are required.
2. If the directive is present, find the directory in which the ScoreBoardFile would be
created. The default value is the ServerRoot/logs directory.
3. Modify the directory if it is within the Apache DocumentRoot or if it is on an NFS
mounted file system and not a locally mounted hard drive.
4. Change the directory ownership and group to be root:root.
5. Change the directory permissions so it is only writable by root or the user under
which apache initially starts up (default is root).

## 3.11 Ensure Group Write Access for the Apache Directories and Files Is Properly Restricted (Scored)

Level: L1 , L2

Perform the following to remove group write access on the $APACHE_PREFIX directories:

```text
# chmod -R g-w $APACHE_PREFIX
```

## 3.12 Ensure Group Write Access for the Document Root Directories and Files Is Properly Restricted (Scored)

Level: L1 , L2

Perform the following to remove group write access on the $DOCROOT directories and files
for the apache group.

```text
# find -L $DOCROOT -group $GRP -perm /g=w -print | xargs chmod g-w
```

## 3.13 Ensure Access to Special Purpose Application Writable Directories is Properly Restricted (Not Scored)

Level: L1 , L2

Perform the following:
1. Single Purpose Directory – Create separate directories of the multipurpose
directory, and adjust the application configuration and directory ownership and
permissions appropriately.
2. Outside the Configured Web DocumentRoot – Move the writable directory to a
more suitable location NOT under the DocumentRoot directory. A location within
the /var/ filesystem may be a good choice for changeable data.
3. Owned by the root User or an Administrator Account – Change the ownership to
root or an administrator.

```text
chown root $WR_DIR
```

4. Not writable by Other – Remove the other write permissions, use group write or
ACLs to provide the least privileges necessary.

```text
chmod o-w $WR_DIR
```

## 4.1 Ensure Access to OS Root Directory Is Denied By Default (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find a root \<Directory\> element.
2. Have a single Order directive and set its value to deny, allow.
3. Have a Deny directive and set its value to from all.
4. Remove all Allow directives from the root \<Directory\> element.

```text
<Directory />
   . . .
   Order deny,allow
   Deny from all
   . . .
</Directory>
```

## 4.2 Ensure Appropriate Access to Web Content Is Allowed (Not Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find all \<Directory\> and \<Location\> elements. There should be one for the
document root and any special purpose directories or locations. There are likely to
be other access control directives in other contexts, such as virtual hosts or special
elements like \<Proxy\>.
2. Add a single Order directive and set the value to deny, allow.
3. Include the appropriate Allow and Deny directives, with values that are appropriate
for the purposes of the directory.
The configurations below are just a few possible examples.

```text
<Directory "/var/www/html/">
    Order deny,allow
    Deny from all
    Allow from 192.169.
</Directory>
<Directory "/var/www/html/">
    Order allow,deny
    Allow from all
</Directory>
<Location /usage>
    Order deny,allow
    Deny from all
    Allow from 127.0.0.1
    Allow from ::1
</Location>
```

## 4.3 Ensure OverRide Is Disabled for the OS Root Directory (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find a root \<Directory\> element.
2. Add a single AllowOverride directive if there is none.
3. Set the value for AllowOverride to None.

```text
<Directory />
    . . .
    AllowOverride None
    . . .
</Directory>
```

## 4.4 Ensure OverRide Is Disabled for All Directories (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find AllowOverride directives.
2. Set the value for all AllowOverride directives to None.

```text
. . .
AllowOverride None
. . .
```

## 5.1 Ensure Options for the OS Root Directory Are Restricted (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find a root \<Directory\> element.
2. Add a single Options directive if there is none.
3. Set the value for Options to None.

```text
<Directory />
    . . .
    Options None
    . . .
</Directory>
```

## 5.2 Ensure Options for the Web Root Directory Are Restricted (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find the document root \<Directory\> element.
2. Add or modify any existing Options directive to have a value of None or Multiviews,
if multiviews are needed.

```text
<Directory "/usr/local/apache2/htdocs">
    . . .
    Options None
    . . .
</Directory>
```

## 5.3 Ensure Options for Other Directories Are Minimized (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Search the Apache configuration files (httpd.conf and any included configuration
files) to find all \<Directory\> elements.
2. Add or modify any existing Options directive to NOT have a value of Includes.
Other options may be set if necessary and appropriate as described above.

## 5.4 Ensure Default HTML Content Is Removed (Scored)

Level: L1 , L2

Review all pre-installed content and remove content which is not required. In particular,
look for unnecessary content in the document root directory, in a configuration directory
such as conf/extra directory, or as a Unix/Linux package.
1. Remove the default index.html or welcome page if it is a separate package. If the
default welcome page is part of the main Apache httpd package, such as it is on Red
Hat Linux, then comment out the configuration as shown below. Removing a file
such as the welcome.conf is not recommended as it may get replaced if the package
is updated.

```text
#
# This configuration file enables the default "Welcome"
# page if there is no default index page present for
# the root URL. To disable the Welcome page, comment
# out all the lines below.
#
##<LocationMatch "^/+$">
##     Options -Indexes
##     ErrorDocument 403 /error/noindex.html
##</LocationMatch>
```

2. Remove the Apache user manual content or comment out configurations
referencing the manual.

```text
# yum erase httpd-manual
```

3. Remove or comment out any Server Status handler configuration.

```text
#
# Allow server status reports generated by mod_status,
# with the URL of http://servername/server-status
# Change the ".example.com" to match your domain to enable.
#
##<Location /server-status>
##     SetHandler server-status
##     Order deny,allow
##     Deny from all
##     Allow from .example.com
##</Location>
```

4. Remove or comment out any Server Information handler configuration.

```text
#
# Allow remote server configuration reports, with the URL of
# http://servername/server-info (requires that mod_info.c be loaded).
# Change the ".example.com" to match your domain to enable.
#
##<Location /server-info>
##     SetHandler server-info
##     Order deny,allow
##     Deny from all
##     Allow from .example.com
##</Location>
```

5. Remove or comment out any other handler configurations such as perl-status.

```text
# This will allow remote server configuration reports, with the URL of
# http://servername/perl-status
# Change the ".example.com" to match your domain to enable.
#
##<Location /perl-status>
##     SetHandler perl-script
##     PerlResponseHandler Apache2::Status
##     Order deny,allow
##     Deny from all
##     Allow from .example.com
##</Location>
```

## 5.5 Ensure the Default CGI Content printenv Script Is Removed (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Locate cgi-bin files and directories enabled in the Apache configuration via the
Script, ScriptAlias, ScriptAliasMatch, or ScriptInterpreterSource directives.
2. Remove the printenv default CGI in the cgi-bin directory if it is installed.

```text
# rm $APACHE_PREFIX/cgi-bin/printenv
```

Notes:
The default source build does not include the printenv script.

## 5.6 Ensure the Default CGI Content test-cgi Script Is Removed (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Locate cgi-bin files and directories enabled in the Apache configuration via Script,
ScriptAlias, ScriptAliasMatch, or ScriptInterpreterSource directives.
2. Remove the test-cgi default CGI in the cgi-bin directory if it is installed.

```text
# rm $APACHE_PREFIX/cgi-bin/test-cgi
```

## 5.7 Ensure HTTP Request Methods Are Restricted (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Locate the Apache configuration files and included configuration files.
2. Search for the directive on the document root directory, such as:

```text
<Directory "/usr/local/apache2/htdocs">
    . . .
</Directory>
```

3. Ensure that the access control order within the \<Directory\> directive is
deny,allow.

```text
Order allow,deny
```

4. Add a directive as shown below within the group of document root directives.

```text
# Limit HTTP methods to standard methods. Note: Does not limit TRACE <LimitExcept GET POST OPTIONS>
    Deny from all
</LimitExcept>
```

5. Search for other directives in the Apache configuration files in places other than the
root directory, and add the same directives to each. It is very important to
understand that the directives are based on the OS file system hierarchy as accessed
by Apache and not the hierarchy of the locations within web site URLs.

```text
<Directory "/usr/local/apache2/cgi-bin">
    . . .
    Order allow,deny
    # Limit HTTP methods
    <LimitExcept GET POST OPTIONS>
        Deny from all
    </LimitExcept>
</Directory>
```

## 5.8 Ensure the HTTP TRACE Method Is Disabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Locate the main Apache configuration file such as httpd.conf.
2. Add a TraceEnable directive to the server level configuration with a value of off.
Server level configuration is the top level configuration, not nested within any other
directives like \<Directory\> or \<Location\>.

```text
TraceEnable off
```

## 5.9 Ensure Old HTTP Protocol Versions Are Disallowed (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Load the mod_rewrite module for Apache by doing either one of the following:
a. Build Apache with mod_rewrite statically loaded during the build by adding
the --enable-rewrite option to the ./configure script.

```text
./configure --enable-rewrite
```

b. Or, dynamically load the module with the LoadModule directive in the
httpd.conf configuration file.

```text
LoadModule rewrite_module modules/mod_rewrite.so
```

2. Add the RewriteEngine directive to the configuration within the global server
context with the value of on so the rewrite engine is enabled.

```text
RewriteEngine On
```

3. Locate the main Apache configuration file such as httpd.conf, and add the following
rewrite condition to match HTTP/1.1 and the rewrite rule to the top server level
configuration to disallow other protocol versions.

```text
RewriteEngine On
RewriteCond %{THE_REQUEST} !HTTP/1\.1$
RewriteRule .* - [F]
```

4. By default, mod_rewrite configuration settings from the main server context are not
inherited by virtual hosts. Therefore, it is also necessary to add the following
directives in each section to inherit the main server settings:

```text
RewriteEngine On
RewriteOptions Inherit
```

## 5.10 Ensure Access to .ht* Files Is Restricted (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the following lines in the Apache configuration file at the server
configuration level:

```text
<FilesMatch "^\.ht">
   Order allow,deny
   Deny from all
</FilesMatch>
```

## 5.11 Ensure Access to Inappropriate File Extensions Is Restricted (Scored)

Level: L2

Perform the following to implement the recommended state:
1. Compile a list of existing file extensions on the web server. The following find/awk
command may be useful but is likely to need some customization according to the
appropriate webroot directories for your web server. Please note that the find
command skips over any files without a dot (.) in the filename, as these are not
expected to be appropriate web content.

```text
find */htdocs -type f -name '*.*' | awk -F. '{print $NF }' | sort -u
```

2. Review the list of existing file extensions. Remove those that are inappropriate and
add any appropriate file extensions expected to be added to the web server in the
near future.
3. Add the FilesMatch directive below, which denies access to all files by default.

```text
# Block all files by default, unless specifically allowed.
<FilesMatch "^.*$">
    Order Deny,Allow
    Deny from all
</FilesMatch>
```

4. Add another FilesMatch directive that allows access to those file extensions
specifically allowed from the review process in step 2. An example FilesMatch
directive is below. The file extensions in the regular expression should match your
approved list, and not necessarily the expression below.

```text
# Allow files with specifically approved file extensions
# Such as (css, htm; html; js; pdf; txt; xml; xsl; ...),
# images (gif; ico; jpeg; jpg; png; ...), multimedia
<FilesMatch "^.*\.(css|html?|js|pdf|txt|xml|xsl|gif|ico|jpe?g|png)$">
    Order Deny,Allow
    Allow from all
</FilesMatch>
```

## 5.12 Ensure IP Address Based Requests Are Disallowed (Scored)

Level: L2

Perform the following to implement the recommended state:
1. Load the mod_rewrite module for Apache by doing either one of the following:
a. Build Apache with mod_rewrite statically loaded during the build by adding
the --enable-rewrite option to the ./configure script.

```text
/configure --enable-rewrite
```

b. Or, dynamically load the module with the LoadModule directive in the
httpd.conf configuration file.

```text
LoadModule rewrite_module modules/mod_rewrite.so
```

2. Add the RewriteEngine directive to the configuration within the global server
context with the value of on so the rewrite engine is enabled.

```text
RewriteEngine On
```

3. Locate the Apache configuration file such as httpd.conf and add the following
rewrite condition to match the expected host name of the top server level
configuration.

```text
RewriteCond %{HTTP_HOST} !^www\.example\.com [NC]
RewriteCond %{REQUEST_URI} !^/error [NC]
RewriteRule ^.(.*) - [L,F]
```

## 5.13 Ensure the IP Addresses for Listening for Requests Are Specified (Scored)

Level: L2

Perform the following to implement the recommended state:
1. Find any Listen directives in the Apache configuration file with no IP address
specified or with an IP address of all zeroes similar to the examples below. Keep in
mind there may be both IPv4 and IPv6 addresses on the system.

```text
Listen 80
Listen 0.0.0.0:80
Listen [::ffff:0.0.0.0]:80
```

2. Modify the Listen directives in the Apache configuration file to have explicit IP
addresses according to the intended usage. Multiple Listen directives may be
specified for each IP address and port.

```text
Listen 10.1.2.3:80
Listen 192.168.4.5:80
Listen [2001:db8::a00:20ff:fea7:ccea]:80
```

## 5.14 Ensure Browser Framing Is Restricted (Scored)

Level: L2

Perform the following to implement the recommended state:
Add or modify the Header directive for the X-Frame-Options header in the Apache
configuration to have the condition always, an action of append, and a value of SAMEORIGIN,
as shown below.

```text
Header always append X-Frame-Options SAMEORIGIN
```

## 6.1 Ensure the Error Log Filename and Severity Level Are Configured Correctly (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Add or modify the LogLevel in the Apache configuration to have a value of notice or
lower. Note that is it is compliant to have a value of info or debug if there is a need
for a more verbose log and the storage and monitoring processes are capable of
handling the extra load. The recommended value is notice.

```text
LogLevel notice
```

2. Add an ErrorLog directive if not already configured. The file path may be relative or
absolute, or the logs may be configured to be sent to a syslog server.

```text
ErrorLog "logs/error_log"
```

3. Add a similar ErrorLog directive for each virtual host configured if the virtual host
will have different people responsible for the web site. Each responsible individual
or organization needs access to their own web logs.

## 6.2 Ensure a Syslog Facility Is Configured for Error Logging (Scored)

Level: L2

Perform the following to implement the recommended state:
1. Add an ErrorLog directive if not already configured. Any appropriate syslog facility
may be used in place of local1.

```text
ErrorLog "syslog:local1"
```

2. Add a similar ErrorLog directive for each virtual host if necessary.

## 6.3 Ensure the Server Access Log Is Configured Correctly (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Add or modify the LogFormat directives in the Apache configuration to use the
combined` format show as shown below.

```text
LogFormat "%h %l %u %t \"%r\" %>s %b \"%{Referer}i\" \"%{User-agent}i\"" combined
```

2. Add or modify the CustomLog directives in the Apache configuration to use the
combined format with an appropriate log file, syslog facility or piped logging utility.

```text
CustomLog log/access_log combined
```

3. Add a similar CustomLog directives for each virtual host configured if the virtual host
will have different people responsible for the web site. Each responsible individual
or organization needs access to their own web logs as well as the
skills/training/tools for monitoring the logs.

## 6.4 Ensure Log Storage and Rotation Is Configured Correctly (Scored)

Level: L1 , L2

To implement the recommended state, do either option a) if using the Linux logrotate
utility or option b) if using a piped logging utility such as the Apache rotatelogs:
a) File Logging with Logrotate:
1. Add or modify the web log rotation configuration to match your configured log files
in /etc/logrotate.d/httpd to be similar to the following.

```text
/var/log/httpd/*log {
    missingok
    notifempty
    sharedscripts
       postrotate
    /bin/kill -HUP 'cat /var/run/httpd.pid 2>/dev/null' 2> /dev/null || true
    endscript
}
```

2. Modify the rotation period and number of logs to keep so that at least 13 weeks or
three months of logs are retained. This may be done as the default value for all logs
in /etc/logrotate.conf or in the web specific log rotation configuration in
/etc/logrotate.d/httpd to be similar to the following.

```text
# rotate log files weekly
weekly
# keep 1 year of logs
rotate 52
```

3. For each virtual host configured with its own log files, ensure those log files are also
included in a similar log rotation.
b) Piped Logging:
1. Configure the log rotation interval and log filenames to a suitable interval such as
daily.

```text
CustomLog "|bin/rotatelogs -l /var/logs/logfile.%Y.%m.%d 86400" combined
```

2. Ensure the log file naming and any rotation scripts provide for retaining at least
three months or 13 weeks of log files.
3. For each virtual host configured with its own log files, ensure those log files are
included in a similar log rotation.

## 6.5 Ensure Applicable Patches Are Applied (Scored)

Level: L1 , L2

Update to the latest Apache release available according to either of the following:
1. When building from source:
a. Read release notes and related security patch information.
b. Download latest source and any dependent modules such as mod_security.
c. Build new Apache software according to your build process with the same
configuration options.
d. Install and test the new software according to your organization's testing
process.
e. Move to production according to your organization's deployment process.
2. When using platform packages:
a. Read release notes and related security patch information.
b. Download and install latest available Apache package and any dependent
software.
c. Test the new software according to your organization's testing process.
d. Move to production according to your organization's deployment process.

## 6.6 Ensure ModSecurity Is Installed and Enabled (Scored)

Level: L2

Perform the following to enable the module:
1. Install the ModSecurity module if it is not already installed in
modules/mod_security2.so. It may be installed via OS package installation (such as
apt-get or yum) or built from the source files. See
https://www.modsecurity.org/download.html for details.
2. Add or modify the LoadModule directive if not already present in the Apache
configuration as shown below. Typically, the LoadModule directive is placed in the
file named mod_security.conf, which is included in the Apache configuration:

```text
LoadModule security2_module modules/mod_security2.so
```

## 6.7 Ensure the OWASP ModSecurity Core Rule Set Is Installed and Enabled (Scored)

Level: L2

Install, configure and test the OWASP ModSecurity Core Rule Set:
1. Download the OWASP ModSecurity CRS from the project page
https://www.owasp.org/index.php/Category:OWASP_ModSecurity_Core_Rule_Set_
Project.
2. Unbundle the archive and follow the instructions in the INSTALL file.
3. The modsecurity_crs_10_setup.conf file is required, and rules in the base_rules
directory are intended as a baseline useful for most applications.
4. Test the application for correct functionality after installing the CRS. Check web
server error logs and the modsec_audit.log file for blocked requests due to false
positives.
5. It is also recommended to test the application response to malicious traffic such as
an automated web application scanner to ensure the rules are active. The web
server error log and modsec_audit.log files should show logs of the attacks and the
server's response codes.

## 7.1 Ensure mod_ssl and/or mod_nss Is Installed (Scored)

Level: L1 , L2

Perform either of the following to implement the recommended state:
1. For Apache installations built from source, use the option --with-ssl= to specify
the openssl path, and the --enable-ssl configure option to add the SSL modules to
the build. The --with-included-apr configure option may be necessary if there are
conflicts with the platform version. See the Apache documentation on building from
source http://httpd.apache.org/docs/2.2/install.html for details.

```text
# ./configure --with-included-apr --with-ssl=$OPENSSL_DIR --enable-ssl
```

2. For installations using OS packages, it is typically just a matter of ensuring the
mod_ssl package is installed. The mod_nss package might also be installed. The
following yum command is suitable for Red Hat Linux.

```text
# yum install mod_ssl
```

## 7.2 Ensure a Valid Trusted Certificate Is Installed (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Decide on the hostname to be used for the certificate. It is important to remember
that the browser will compare the hostname in the URL to the common name in the
certificate, so it is important that all https: URLs match the correct hostname.
Specifically, the hostname www.example.com is not the same as example.com nor the
same as ssl.example.com.
2. Generate a private key using openssl. Although certificate key lengths of 1024 have
been common in the past, a key length of 2048 is now recommended for strong
authentication. The key must be kept confidential and will be encrypted with a
passphrase by default. Follow the steps below and respond to the prompts for a
passphrase. See the Apache or OpenSSL documentation for details:
o http://httpd.apache.org/docs/2.2/ssl/ssl_faq.html#realcert
o http://www.openssl.org/docs/HOWTO/certificates.txt

```text
# cd /etc/pki/tls/certs
# umask 077
# openssl genrsa -aes128 2048 > example.com.key
Generating RSA private key, 2048 bit long modulus
...+++
............+++
e is 65537 (0x10001)
Enter pass phrase:
Verifying - Enter pass phrase:
```

3. Create a certificate specific template configuration file. It is important that common
name in the certificate exactly make the web host name in the intended URL. If there
are multiple host names which may be used, as is very common, then the
subjectAltName (SAN) field should be filled with all of the alternate names. Creating
a template configuration file specific to the server certificate is helpful, as it allows
for multiple entries in the subjectAltName. Also, any typos in the CSR can be
potentially costly due to the lost time, so using a file, rather than hand typing helps
prevent errors. To create a template configuration file, make a local copy of the
openssl.cnf typically found in /etc/ssl/ or /etc/pki/tls/

```text
# cp /etc/ssl/openssl.cnf ex1.cnf>
```

4. Find the request section which follows the line “[ req ]". Then add or modify the
configuration file to include the appropriate values for the host names. It is
recommended (but not required) that the first subjectAltName match the
commonName.

```text
[ req ]
. . .
distinguished_name = req_distinguished_name
req_extensions = req_ext
[ req_ext ]
subjectAltName = @alt_names
[alt_names]
DNS.1 = www.example.com
DNS.2 = example.com
DNS.3 = app.example.com
DNS.4 = service.example.com
```

5. Continue editing the configuration file under the request distinguished name section
to change the existing default values in the configuration file to match the desired
certificates information.

```text
[ req_distinguished_name ]
countryName_default             = GB
stateOrProvinceName_default     = Scotland
localityName_default            = Glasgow
0.organizationName_default      = Example Company Ltd organizationalUnitName_default  = ICT
commonName_default              = www.example.com
```

6. Now generate the CSR from the template file, verifying the information. If the default
values were placed in the template, then just press enter to confirm the default
value.

```text
# openssl req -new -config ex2.cnf -out example.com.csr -key example.com.key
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
```

7. Review and verify the CSR information including the SAN by displaying the
information.

```text
# openssl req -in ex2.csr -text | more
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
```

8. Now move the private key to its intended directory.

```text
# mv www.example.com.key /etc/ssl/private/
```

9. Send the certificate signing request (CSR) to a certificate signing authority to be
signed, and follow their instructions for submission and validation. The CSR and the
final signed certificate are just encoded text and need to be protected for integrity,
but not confidentiality. This certificate will be given out for every SSL connection
made.
10. The resulting signed certificate may be named www.example.com.crt and placed in
/etc/ssl/certs/ as readable by all (mode 0444). Please note that the certificate
authority does not need the private key (example.com.key) and this file must be
carefully protected. With a decrypted copy of the private key, it would be possible to
decrypt all conversations with the server.
11. Do not forget the passphrase used to encrypt the private key. It will be required
every time the server is started in https mode. If it is necessary to avoid requiring an
administrator having to type the passphrase every time the httpd service is started,
the private key may be stored in clear text. Storing the private key in clear text
increases the convenience while increasing the risk of disclosure of the key, but may
be appropriate for the sake of being able to restart, if the risks are well managed. Be
sure that the key file is only readable by root. To decrypt the private key and store it
in clear text file the following openssl command may be used. You can tell by the
private key headers whether it is encrypted or clear text.

```text
# cd /etc/ssl/private/
# umask 077
# openssl rsa -in www.example.com.key -out www.example.com.key.clear
```

12. Locate the Apache configuration file for mod_ssl and add or modify the
SSLCertificateFile and SSLCertificateKeyFiledirectives to have the correct
path for the private key and signed certificate files. If a clear text key is referenced
then a passphrase will not be required. You may need to configure the CA's
certificate along with any intermediate CA certificates that signed your certificate
using the SSLCertificateChainFile directive. As an alternative, starting with
Apache version 2.4.8 the CA and intermediate certificates may be concatenated to
the server certificate configured with the SSLCertificateFile directive instead.

```text
SSLCertificateFile /etc/ssl/certs/example.com.crt SSLCertificateKeyFile /etc/ssl/private/example.com.key
# Default CA file, can be replaced with your CA certificate. SSLCertificateChainFile /etc/ssl/certs/server-chain.crt
```

13. Lastly, start or restart the httpd service and verify correct functioning with your
favorite browser.

## 7.3 Ensure the Server's Private Key Is Protected (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. All private keys must be stored separately from the public certificates. Find all
SSLCertificateFile directives in the Apache configuration files. For any
SSLCertificateFile directives that do not have a corresponding separate
SSLCertificateKeyFile directive, move the key to a separate file from the
certificate, and add the SSLCertificateKeyFile directive for the key file.
2. For each SSLCertificateKeyFile directive, change the ownership and permissions
on the server private key to be owned by root:root with permission 0400.

## 7.4 Ensure Weak SSL Protocols Are Disabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Search the Apache configuration files for the SSLProtocol directive. Add the directive if not
present or change the value to match one of the following values. The first setting TLS1.2 is
preferred when it is acceptable to also disable the TLSv1.0 and TLSv1.1 protocols. See the
level 2 recommendation "Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled" for
details.

```text
SSLProtocol TLS1.2
SSLProtocol TLSv1
```

## 7.5 Ensure Weak SSL/TLS Ciphers Are Disabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Ensure the SSLCipherSuite includes all of the following:
!NULL:!SSLv2:!RC4:!aNULL values. For example add or modify the following line in the
Apache server level configuration and every virtual host that is TLS enabled:

```text
SSLHonorCipherOrder On
SSLCipherSuite ALL:!EXP:!NULL:!LOW:!SSLv2:!RC4:!aNULL
```

It is not recommended to add !SSLv3 to the directive even if the SSLv3 protocol is not in
use. Doing so disables ALL of the ciphers that may used with SSLv3, which includes the
same ciphers used with the TLS protocols. The !aNULL will disable both the ADH and
AECDH ciphers, so the !ADH is not required.
IMPORTANT NOTE: The above SSLCipherSuite value disables only the weak ciphers but
allows medium strength and other ciphers which should also be disabled. Refer to the
remaining TLS benchmark recommendations for stronger cipher suite values. The
following cipher suite value will meet all of the level 1 and level 2 benchmark
recommendations. As always, testing prior to production use is highly recommended.

```text
SSLHonorCipherOrder On
SSLCipherSuite EECDH:EDH:!NULL:!SSLv2:!RC4:!aNULL:!3DES:!IDEA
```

## 7.6 Ensure Insecure SSL Renegotiation Is Not Enabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Search the Apache configuration files for the SSLInsecureRenegotiation directive. If the
directive is present, modify the value to be off. If the directive is not present, no action is
required.

```text
SSLInsecureRenegotiation off
```

## 7.7 Ensure SSL Compression is Not Enabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Verify the Apache version is 2.2.24 or later, with the command httpd -v.
2. Search the Apache configuration files for the SSLCompression directive.
3. Add or update the directive to have a value of off.

## 7.8 Ensure Medium Strength SSL/TLS Ciphers Are Disabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the following lines in the Apache server level configuration and every virtual
host that is SSL/TLS enabled:

```text
SSLHonorCipherOrder On
SSLCipherSuite ALL:!EXP:!NULL:!LOW:!SSLv2:!RC4:!aNULL:!3DES:!IDEA
```

IMPORTANT NOTE: The above SSLCipherSuite value disables only the weak and medium
ciphers but allows other ciphers which should also be disabled. Refer to the remaining TLS
benchmark recommendations for more stronger cipher suite values. The following cipher
suite value will meet all of the level 1 and level 2 benchmark recommendations. As always,
testing prior to production use is highly recommended.

```text
SSLHonorCipherOrder On
SSLCipherSuite EECDH:EDH:!NULL:!SSLv2:!RC4:!aNULL:!3DES:!IDEA
```

## 7.9 Ensure All Web Content is Accessed via HTTPS (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Move the web content to a TLS enabled website, and add an HTTP Redirect directive to the
Apache configuration file to redirect to the TLS enabled website similar to the example
shown.

```text
Redirect permanent / https://www.cisecurity.org/
```

## 7.10 Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled (Scored)

Level: L2

Perform the following to implement the recommended state:
1. Check if the TLSv1.3 protocol is supported by the Apache server by either checking
that the version of OpenSSL is 1.1.1 or later or place the TLSv1.3 value in the
SSLProtocol string of a configuration file and check the syntax with the httpd -t
command before using the file in production. Two examples below are shown of
servers that do support the TLSv1.3 protocol.

```text
$ openssl version
OpenSSL 1.1.1a  20 Nov 2018
### _(Add TLSv1.3 to the SSLProtocol directive)_
# httpd -t
Syntax OK
```

2. Search the Apache configuration files for the SSLProtocol directive; add the
directive, if not present, or change the value to TLSv1.2 or TLSv1.2 TLSv1.3 if the
TLSv1.3 protocol is supported.

## 7.11 Ensure HTTP Strict Transport Security Is Enabled (Scored)

Level: L2

Perform the following to implement the recommended state:
Add a Header directive as shown below in the Apache server level configuration and every
virtual host that is SSL enabled. The includeSubDomains and preload flags may be included
in the header, but are not required.

```text
Header always set Strict-Transport-Security "max-age=600”; includeSubDomains; preload
- or -
Header always set Strict-Transport-Security "max-age=600”
```

## 7.12 Ensure Only Cipher Suites That Provide Forward Secrecy Are Enabled (Scored)

Level: L2

Perform one of the following to implement the recommended state:
• Add or modify the following line in the Apache server level configuration and every
virtual host that is SSL/TLS enabled:

```text
SSLCipherSuite EECDH:EDH:!NULL:!SSLv2:!RC4:!aNULL:!3DES:!IDEA
```

• The more recent versions of openssl (such as 1.0.2 and newer) will support the
usage of ECDHE as a synonym for EECDH and DHE as a synonym for EDH in the cipher
specification. The usage of ECDHE and DHE are preferred so that the specification
matches the expected output. So, the cipher specification could be:

```text
SSLCipherSuite ECDHE:DHE:!NULL:!SSLv2:!RC4:!aNULL:!3DES:!IDEA
```

## 8.1 Ensure ServerTokens is Set to 'Prod' or 'ProductOnly' (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the ServerTokens directive as shown below to have the value of Prod or
ProductOnly:

```text
ServerTokens Prod
```

## 8.2 Ensure ServerSignature Is Not Enabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the ServerSignature directive as shown below to have the value of Off:

```text
ServerSignature Off
```

## 8.3 Ensure All Default Apache Content Is Removed (Scored)

Level: L2

Perform either of the following to implement the recommended state:
1. The default source build places the auto-index and icon configurations in the
extra/httpd-autoindex.conf file, so it can be disabled by leaving the include line
commented out in the main httpd.conf file, as shown below.

```text
# Fancy directory listings
#Include conf/extra/httpd-autoindex.conf
```

2. Alternatively, the icon alias directive and the directory access control configuration
can be commented out as shown:

```text
# We include the /icons/ alias for FancyIndexed directory listings. If
# you do not use FancyIndexing, you may comment this out.
#
#Alias /icons/ "/var/www/icons/"
#<Directory "/var/www/icons">
#     Options Indexes MultiViews FollowSymLinks
#     AllowOverride None
#     Order allow,deny
#     Allow from all
#</Directory>
```

## 8.4 Ensure ETag Response Header Fields Do Not Include Inodes (Scored)

Level: L2

Perform the following to implement the recommended state:
Add or modify the FileETag directive in the server and each virtual host configuration to
have the value None or MTime Size.

## 9.1 Ensure the TimeOut Is Set Properly (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the Timeout directive in the Apache configuration files to have a value of 10
seconds or less.

```text
Timeout 10
```

## 9.2 Ensure KeepAlive Is Enabled (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the KeepAlive directive in the Apache configuration to have a value of On.

```text
KeepAlive On
```

## 9.3 Ensure MaxKeepAliveRequests Is Set Properly (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the MaxKeepAliveRequests directive in the Apache configuration to have a
value of 100 or more.

```text
MaxKeepAliveRequests 100
```

## 9.4 Ensure the KeepAliveTimeout Is Set Properly (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
Add or modify the KeepAliveTimeout directive in the Apache configuration to have a value
of 15 or less.

```text
KeepAliveTimeout 15
```

## 9.5 Ensure the Timeout Limits for Request Headers is Set to 40 or Less (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Load the mod_requesttimeout module in the Apache configuration with the
following.

```text
LoadModule reqtimeout_module modules/mod_reqtimeout.so
```

2. Add a RequestReadTimeout directive similar to the one below with the maximum
request header timeout value of 40 seconds or less.

```text
RequestReadTimeout header=20-40,MinRate=500 body=20,MinRate=500
```

## 9.6 Ensure Timeout Limits for the Request Body Are Set Properly (Scored)

Level: L1 , L2

Perform the following to implement the recommended state:
1. Load the mod_requesttimeout module in the Apache configuration with the
following.

```text
LoadModule reqtimeout_module modules/mod_reqtimeout.so
```

2. Add a RequestReadTimeout directive similar to the one below with the maximum
request body timeout value of 20 seconds or less.

```text
RequestReadTimeout header=20-40,MinRate=500 body=20,MinRate=500
```

## 10.1 Ensure the LimitRequestLine directive is Set to 512 or less (Scored)

Level: L2

Perform the following to implement the recommended state:
Add or modify the LimitRequestLine directive in the Apache configuration to have a value
of 512 or less.

```text
LimitRequestLine 512
```

## 10.2 Ensure the LimitRequestFields Directive is Set to 100 or Less (Scored)

Level: L2

Perform the following to implement the recommended state:
Add or modify the LimitRequestFields directive in the Apache configuration to have a
value of 100 or less. If the directive is not present, the default depends on a compile time
configuration, but defaults to a value of 100.

```text
LimitRequestFields 100
```

## 10.3 Ensure the LimitRequestFieldsize Directive is Set to 1024 or Less (Scored)

Level: L2

Perform the following to implement the recommended state:
Add or modify the LimitRequestFieldSize directive in the Apache configuration to have a
value of 1024 or less.

```text
LimitRequestFieldsize 1024
```

## 10.4 Ensure the LimitRequestBody Directive is Set to 102400 or Less (Scored)

Level: L2

Perform the following to implement the recommended state:
Add or modify the LimitRequestBody directive in the Apache configuration to have a value
of 102400 (100K) or less. Please read the Apache documentation so it is understood this
directive will limit the size of file uploads to the web server.

```text
LimitRequestBody 102400
```

## 11.1 Ensure SELinux Is Enabled in Enforcing Mode (Scored)

Level: L2

Perform the following to implement the recommended state:
If SELinux is not enabled in the configuration file, edit the file /etc/selinux/config and set
the value of SELINUX as enforcing. Reboot the system for the new configuration to be
effective.

```text
SELINUX=enforcing
```

If the current mode is not enforcing and an immediate reboot is not possible, the current
mode can be set to enforcing with the command shown below.

```text
# setenforce 1
```

## 11.2 Ensure Apache Processes Run in the httpd_t Confined Context (Scored)

Level: L2

Perform the following to implement the recommended state:
If the running httpd processes are not confined to the httpd_t SELinux context, check the
context for the httpd binary and the apachectl binary, and set the httpd binary to have a
context of httpd_exec_t and the apachectl executable to have a context of initrc_exec_t,
as shown below. Also note that on some platforms, such as Ubuntu, the Apache executable
is named apache2 instead of httpd.

```text
# ls -alZ /usr/sbin/httpd /usr/sbin/httpd.* /usr/sbin/apachectl
-rwxr-xr-x. root root system_u:object_r:initrc_exec_t:s0 /usr/sbin/apachectl -rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd -rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.worker
-rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.event
```

If the executable files are not labeled correctly, they may be relabeled with the chcon
command, as shown; however, the file system labeling is based on the SELinux file context
policies, and the file systems will on some occasions be relabeled according to the policy.

```text
# chcon -t initrc_exec_t /usr/sbin/apachectl
# chcon -t httpd_exec_t /usr/sbin/httpd /usr/sbin/httpd.*
```

Since the file system may be relabeled based on SELinux policy, it's best to check the
SELinux policy with the semanage fcontext -l option. If the policy is not present, add the
pattern to the policy using the -a option. The restorecon command shown below will
restore the file context label according to the current policy, and is required if a pattern
was added.

```text
# ### Check the Policy
# semanage fcontext -l | fgrep 'apachectl'
/usr/sbin/apachectl regular file system_u:object_r:initrc_exec_t:s0
# semanage fcontext -l | fgrep '/usr/sbin/httpd'
/usr/sbin/httpd regular file system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.worker regular file system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.event regular file system_u:object_r:httpd_exec_t:s0
# ### Add to the policy, if not present
# semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd'
# semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd.worker'
# semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd.event'
# semanage fcontext -f -- -a -t initrc_exec_t /usr/sbin/apachectl
# ### Restore the file labeling accord to the SELinux policy
# restorecon -v /usr/sbin/httpd /usr/sbin/httpd.* /usr/sbin/apachectl
```

## 11.3 Ensure the httpd_t Type Is Not in Permissive Mode (Scored)

Level: L2

Perform the following to implement the recommended state:
If the httpd_t type is in permissive mode, the customized permissive mode should be
deleted with the following semanage command.

```text
# semanage permissive -d httpd_t
```

## 11.4 Ensure Only the Necessary SELinux Booleans Are Enabled (Not Scored)

Level: L2

Perform the following to implement the recommended state:
To disable the SELinux httpd booleans that are determined to be unnecessary, use the
setsebool command as shown below with the -P option to make the change persistent.

```text
# setsebool -P httpd_enable_cgi off
# getsebool httpd_enable_cgi
httpd_enable_cgi --> off
```

## 12.1 Ensure the AppArmor Framework Is Enabled (Scored)

Level: L2

Perform the following to implement the recommended state:
• If the aa-status command is not found, then the AppArmor package is not installed
and needs to be installed using the appropriate Linux distribution package
management. For example:

```text
# apt-get install apparmor
# apt-get install libapache2-mod-apparmor
```

• To enable the AppArmor framework, run the init.d script as shown below.

```text
# /etc/init.d/apparmor start
```

## 12.2 Ensure the Apache AppArmor Profile Is Configured Properly (Not Scored)

Level: L2

Perform the following to implement the recommended state:
1. Stop the Apache server.

```text
# service apache2 stop
```

2. Create a mostly empty apache2 profile based on program dependencies.

```text
# aa-autodep apache2
Writing updated profile for /usr/sbin/apache2.
```

3. Set the apache2 profile in complain mode so access violations will be allowed and
will be logged.

```text
# aa-complain apache2
Setting /usr/sbin/apache2 to complain mode.
```

4. Start the apache2 service.

```text
# service apache2 start
```

5. Thoroughly test the web application, attempting to exercise all intended
functionality so AppArmor will generate the necessary logs of all resources
accessed. The logs are sent via the system syslog utility and are typically found in
either the /var/log/syslog or /var/log/messages files. Also stop and restart the
web server as part of the testing process.
6. Use aa-logprof to update the profile based on logs generated during the testing.
The tool will prompt for suggested modifications to the profile, based on the logs.
The logs may also be reviewed manually in order to update the profile.

```text
# aa-logprof
```

7. Review and edit the profile, removing any inappropriate content and adding
appropriate access rules. Directories with multiple files accessed with the same
permission can be simplified with the usage of wild-cards when appropriate. Reload
the updated profile using the apparmor_parser command.

```text
# apparmor_parser -r /etc/apparmor.d/usr.sbin.apache2
```

8. Test the new updated profile again and check for any new AppArmor denied logs
generated. Update and reload the profile as necessary. Repeat the application tests
until no new AppArmor deny logs are created, except for access which should be
prohibited.

```text
# tail -f /var/log/syslog
```

9. Set the apache2 profile to enforce mode, reload AppArmor, and test the web site
functionality again.

```text
# aa-enforce /usr/sbin/apache2
# /etc/init.d/apparmor reload
```

## 12.3 Ensure the Apache AppArmor Profile Is in Enforce Mode (Scored)

Level: L2

Perform the following to implement the recommended state:
1. Set the profile state to enforce mode.

```text
# aa-enforce apache2
Setting /usr/sbin/apache2 to enforce mode.
```

2. Stop the Apache server and confirm that is it not running. In some cases, the
AppArmor controls may prevent the web server from stopping properly, and it may
be necessary to stop the process manually or even reboot the server.

```text
# service apache2 stop
 * Stopping web server apache2
# service apache2 status
 * apache2 is not running
```

3. Restart the Apache service.

```text
# service apache2 start
 * Starting web server apache2
```
