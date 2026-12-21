# CIS Apache HTTP Server 2.4 Benchmark v2.4.1

Working files for the CIS Apache HTTP Server 2.4 Benchmark v2.4.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Apache_HTTP_Server_2.4_Benchmark_v2.4.1.xlsx` | All 86 recommendations with their audit and remediation details |
| `CIS_Apache_HTTP_Server_2.4_Benchmark_v2.4.1.json` | The same recommendations as JSON |
| `l1_apache_http_server_2_4_v2.sh` | Shell script: 1 ready to run, 23 to review first |
| `l2_apache_http_server_2_4_v2.sh` | Shell script: 1 ready to run, 11 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 57 |
| L2 | 29 |

## Requirements

- Run it on the computer where Apache HTTP Server 2.4 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apache_http_server_2_4_v2.sh --show                 # list the settings and their commands
sudo ./l1_apache_http_server_2_4_v2.sh --apply           # run the ready settings
sudo ./l1_apache_http_server_2_4_v2.sh --apply --only ID # run one setting, also a review one
./l1_apache_http_server_2_4_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apache_http_server_2_4_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (34)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | Ensure Apache Is Installed From the Appropriate Binaries (Manual) | CIS marks it as Manual |
| 2.2 | Ensure the Log Config Module Is Enabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first |
| 2.3 | Ensure the WebDAV Modules Are Disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.4 | Ensure the Status Module Is Disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.5 | Ensure the Autoindex Module Is Disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.6 | Ensure the Proxy Modules Are Disabled if not in use (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.7 | Ensure the User Directories Module Is Disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.8 | Ensure the Info Module Is Disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.9 | Ensure the Basic and Digest Authentication Modules are Disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 3.1 | Ensure the Apache Web Server Runs As a Non-Root User (Automated) | it also needs file content or a setting that is not a command |
| 3.3 | Ensure the Apache User Account Is Locked (Automated) | a mistake can block sign-in or start-up |
| 3.4 | Ensure Apache Directories and Files Are Owned By Root (Automated) | it uses a value that you have to set first |
| 3.5 | Ensure the Group Is Set Correctly on Apache Directories and Files (Automated) | it uses a value that you have to set first |
| 3.6 | Ensure Other Write Access on Apache Directories and Files Is Restricted (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 3.7 | Ensure the Core Dump Directory Is Secured (Manual) | CIS marks it as Manual |
| 3.11 | Ensure Group Write Access for the Apache Directories and Files Is Properly Restricted (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 3.12 | Ensure Group Write Access for the Document Root Directories and Files Is Properly Restricted (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 3.13 | Ensure Access to Special Purpose Application Writable Directories is Properly Restricted (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 5.4 | Ensure Default HTML Content Is Removed (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows; it uses example details, such as a company name or email, to replace with your own; it removes software, so check that nothing needs it |
| 5.5 | Ensure the Default CGI Content printenv Script Is Removed (Manual) | CIS marks it as Manual; it has alternatives or conditions; it uses a value that you have to set first |
| 5.6 | Ensure the Default CGI Content test-cgi Script Is Removed (Manual) | CIS marks it as Manual; it has alternatives or conditions; it uses a value that you have to set first |
| 5.7 | Ensure HTTP Request Methods Are Restricted (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.13 | Ensure Access to Inappropriate File Extensions Is Restricted (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 6.4 | Ensure Log Storage and Rotation Is Configured Correctly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited |
| 7.1 | Ensure mod_ssl and/or mod_nss Is Installed (Automated) | it uses a value that you have to set first |
| 7.2 | Ensure a Valid Trusted Certificate Is Installed (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own |
| 7.4 | Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 8.3 | Ensure All Default Apache Content Is Removed (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 11.1 | Ensure SELinux Is Enabled in Enforcing Mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 11.2 | Ensure Apache Processes Run in the httpd_t Confined Context (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 11.4 | Ensure Only the Necessary SELinux Booleans are Enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 12.1 | Ensure the AppArmor Framework Is Enabled (Automated) | it comes with an example to adapt |
| 12.2 | Ensure the Apache AppArmor Profile Is Configured Properly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 12.3 | Ensure Apache AppArmor Profile is in Enforce Mode (Automated) | part of it is file content or output, not a command |

## Not in the scripts (50)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure the Pre-Installation Planning Checklist Has Been Implemented (Manual) | the benchmark gives no command |
| 1.2 | Ensure the Server Is Not a Multi-Use System (Manual) | the benchmark gives no command |
| 2.1 | Ensure Only Necessary Authentication and Authorization Modules Are Enabled (Manual) | the benchmark gives no command |
| 3.8 | Ensure the Lock File Is Secured (Manual) | the benchmark gives no command |
| 3.9 | Ensure the Pid File Is Secured (Manual) | the benchmark gives no command |
| 3.10 | Ensure the ScoreBoard File Is Secured (Manual) | the benchmark gives no command |
| 4.1 | Ensure Access to OS Root Directory Is Denied By Default (Automated) | the benchmark gives no command |
| 4.2 | Ensure Appropriate Access to Web Content Is Allowed (Manual) | the benchmark gives no command |
| 4.3 | Ensure OverRide Is Disabled for the OS Root Directory (Automated) | the benchmark gives no command |
| 4.4 | Ensure OverRide Is Disabled for All Directories (Automated) | the benchmark gives no command |
| 5.1 | Ensure Options for the OS Root Directory Are Restricted (Automated) | the benchmark gives no command |
| 5.2 | Ensure Options for the Web Root Directory Are Restricted (Automated) | the benchmark gives no command |
| 5.3 | Ensure Options for Other Directories Are Minimized (Automated) | the benchmark gives no command |
| 5.8 | Ensure the HTTP TRACE Method Is Disabled (Automated) | the benchmark gives no command |
| 5.9 | Ensure Old HTTP Protocol Versions Are Disallowed (Automated) | the benchmark gives no command |
| 5.10 | Ensure Access to .ht* Files Is Restricted (Automated) | the benchmark gives no command |
| 5.11 | Ensure Access to .git Files Is Restricted (Manual) | the benchmark gives no command |
| 5.12 | Ensure Access to .svn Files Is Restricted (Manual) | the benchmark gives no command |
| 5.14 | Ensure IP Address Based Requests Are Disallowed (Automated) | the benchmark gives no command |
| 5.15 | Ensure the IP Addresses for Listening for Requests Are Specified (Automated) | the benchmark gives no command |
| 5.16 | Ensure Browser Framing Is Restricted (Automated) | the benchmark gives no command |
| 5.17 | Ensure HTTP Header Referrer-Policy is set appropriately (Manual) | the benchmark gives no command |
| 5.18 | Ensure HTTP Header Permissions-Policy is set appropriately (Manual) | the benchmark gives no command |
| 6.1 | Ensure the Error Log Filename and Severity Level Are Configured Correctly (Automated) | the benchmark gives no command |
| 6.2 | Ensure a Syslog Facility Is Configured for Error Logging (Manual) | the benchmark gives no command |
| 6.3 | Ensure the Server Access Log Is Configured Correctly (Manual) | the benchmark gives no command |
| 6.5 | Ensure Applicable Patches Are Applied (Manual) | the benchmark gives no command |
| 6.6 | Ensure ModSecurity Is Installed and Enabled (Automated) | the benchmark gives no command |
| 7.3 | Ensure the Server's Private Key Is Protected (Manual) | the benchmark gives no command |
| 7.5 | Ensure Weak SSL/TLS Ciphers Are Disabled (Manual) | the benchmark gives no command |
| 7.6 | Ensure Insecure SSL Renegotiation Is Not Enabled (Manual) | the benchmark gives no command |
| 7.7 | Ensure SSL Compression is not Enabled (Manual) | the benchmark gives no command |
| 7.8 | Ensure Medium Strength SSL/TLS Ciphers Are Disabled (Manual) | the benchmark gives no command |
| 7.9 | Ensure All Web Content is Accessed via HTTPS (Manual) | the benchmark gives no command |
| 7.10 | Ensure OCSP Stapling Is Enabled (Manual) | the benchmark gives no command |
| 7.11 | Ensure HTTP Strict Transport Security Is Enabled (Manual) | the benchmark gives no command |
| 7.12 | Ensure Only Cipher Suites That Provide Forward Secrecy Are Enabled (Manual) | the benchmark gives no command |
| 8.1 | Ensure ServerTokens is Set to 'Prod' or 'ProductOnly' (Automated) | the benchmark gives no command |
| 8.2 | Ensure ServerSignature Is Not Enabled (Automated) | the benchmark gives no command |
| 8.4 | Ensure ETag Response Header Fields Do Not Include Inodes (Automated) | the benchmark gives no command |
| 9.1 | Ensure the TimeOut Is Set to 10 or Less (Automated) | the benchmark gives no command |
| 9.2 | Ensure KeepAlive Is Enabled (Automated) | the benchmark gives no command |
| 9.3 | Ensure MaxKeepAliveRequests is Set to a Value of 100 or Greater (Automated) | the benchmark gives no command |
| 9.4 | Ensure KeepAliveTimeout is Set to a Value of 15 or Less (Automated) | the benchmark gives no command |
| 9.5 | Ensure the Timeout Limits for Request Headers is Set to 40 or Less (Manual) | the benchmark gives no command |
| 9.6 | Ensure Timeout Limits for the Request Body is Set to 20 or Less (Manual) | the benchmark gives no command |
| 10.1 | Ensure the LimitRequestLine directive is Set to 8190 or less but not 0 (Automated) | the benchmark gives no command |
| 10.2 | Ensure the LimitRequestFields Directive is Set to 100 or Less but not 0 (Automated) | the benchmark gives no command |
| 10.3 | Ensure the LimitRequestFieldsize Directive is Set to 8190 or Less (Automated) | the benchmark gives no command |
| 10.4 | Ensure the LimitRequestBody Directive is Set to 102400 or Less but not 0 (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
