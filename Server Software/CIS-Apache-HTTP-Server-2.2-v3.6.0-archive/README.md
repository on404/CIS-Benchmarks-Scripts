# CIS Apache HTTP Server 2.2 Benchmark v3.6.0 (archived)

Working files for the CIS Apache HTTP Server 2.2 Benchmark v3.6.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Apache_HTTP_Server_2.2_Benchmark_v3.6.0_ARCHIVE.xlsx` | All 82 recommendations with their audit and remediation details |
| `CIS_Apache_HTTP_Server_2.2_Benchmark_v3.6.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_apache_http_server_2_2_v3.sh` | Shell script: 2 ready to run, 24 to review first |
| `l2_apache_http_server_2_2_v3.sh` | Shell script: 3 ready to run, 33 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 , L2 | 58 |
| L2 | 23 |
| L2 , L1 | 1 |

## Requirements

- Run it on the computer where Apache HTTP Server 2.2 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apache_http_server_2_2_v3.sh --show                 # list the settings and their commands
sudo ./l1_apache_http_server_2_2_v3.sh --apply           # run the ready settings
sudo ./l1_apache_http_server_2_2_v3.sh --apply --only ID # run one setting, also a review one
./l1_apache_http_server_2_2_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apache_http_server_2_2_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (33)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | Ensure Apache Is Installed From the Appropriate Binaries (Not Scored) | CIS marks it as Manual |
| 2.2 | Ensure the Log Config Module Is Enabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first |
| 2.3 | Ensure the WebDAV Modules Are Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.4 | Ensure the Status Module Is Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.5 | Ensure the Autoindex Module Is Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.6 | Ensure the Proxy Modules Are Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.7 | Ensure the User Directories Module Is Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.8 | Ensure the Info Module Is Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 2.9 | Ensure the Basic and Digest Authentication Modules are Disabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it uses a value that you have to set first |
| 3.1 | Ensure the Apache Web Server Runs As a Non-Root User (Scored) | it also needs file content or a setting that is not a command |
| 3.3 | Ensure the Apache User Account Is Locked (Scored) | a mistake can block sign-in or start-up |
| 3.4 | Ensure Apache Directories and Files Are Owned By Root (Scored) | it uses a value that you have to set first |
| 3.5 | Ensure the Group Is Set Correctly on Apache Directories and Files (Scored) | it uses a value that you have to set first |
| 3.6 | Ensure Other Write Access on Apache Directories and Files Is Restricted (Scored) | it uses a value that you have to set first |
| 3.11 | Ensure Group Write Access for the Apache Directories and Files Is Properly Restricted (Scored) | it uses a value that you have to set first |
| 3.12 | Ensure Group Write Access for the Document Root Directories and Files Is Properly Restricted (Scored) | it uses a value that you have to set first |
| 3.13 | Ensure Access to Special Purpose Application Writable Directories is Properly Restricted (Not Scored) | CIS marks it as Manual; it uses a value that you have to set first |
| 5.4 | Ensure Default HTML Content Is Removed (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows; it uses example details, such as a company name or email, to replace with your own; it removes software, so check that nothing needs it |
| 5.5 | Ensure the Default CGI Content printenv Script Is Removed (Scored) | it has alternatives or conditions; it uses a value that you have to set first |
| 5.6 | Ensure the Default CGI Content test-cgi Script Is Removed (Scored) | it has alternatives or conditions; it uses a value that you have to set first |
| 5.7 | Ensure HTTP Request Methods Are Restricted (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.11 | Ensure Access to Inappropriate File Extensions Is Restricted (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 6.4 | Ensure Log Storage and Rotation Is Configured Correctly (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited |
| 7.1 | Ensure mod_ssl and/or mod_nss Is Installed (Scored) | it uses a value that you have to set first |
| 7.2 | Ensure a Valid Trusted Certificate Is Installed (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own |
| 7.10 | Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled (Scored) | part of it is file content or output, not a command |
| 8.3 | Ensure All Default Apache Content Is Removed (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 11.1 | Ensure SELinux Is Enabled in Enforcing Mode (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 11.2 | Ensure Apache Processes Run in the httpd_t Confined Context (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 11.4 | Ensure Only the Necessary SELinux Booleans Are Enabled (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command |
| 12.1 | Ensure the AppArmor Framework Is Enabled (Scored) | it comes with an example to adapt |
| 12.2 | Ensure the Apache AppArmor Profile Is Configured Properly (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 12.3 | Ensure the Apache AppArmor Profile Is in Enforce Mode (Scored) | part of it is file content or output, not a command |

## Not in the scripts (46)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | Ensure the Server Is Not a Multi-Use System (Not Scored) | the benchmark gives no command |
| 2.1 | Ensure Only Necessary Authentication and Authorization Modules Are Enabled (Not Scored) | the benchmark gives no command |
| 3.8 | Ensure the Lock File Is Secured (Scored) | the benchmark gives no command |
| 3.9 | Ensure the Pid File Is Secured (Scored) | the benchmark gives no command |
| 3.10 | Ensure the ScoreBoard File Is Secured (Scored) | the benchmark gives no command |
| 4.1 | Ensure Access to OS Root Directory Is Denied By Default (Scored) | the benchmark gives no command |
| 4.2 | Ensure Appropriate Access to Web Content Is Allowed (Not Scored) | the benchmark gives no command |
| 4.3 | Ensure OverRide Is Disabled for the OS Root Directory (Scored) | the benchmark gives no command |
| 4.4 | Ensure OverRide Is Disabled for All Directories (Scored) | the benchmark gives no command |
| 5.1 | Ensure Options for the OS Root Directory Are Restricted (Scored) | the benchmark gives no command |
| 5.2 | Ensure Options for the Web Root Directory Are Restricted (Scored) | the benchmark gives no command |
| 5.3 | Ensure Options for Other Directories Are Minimized (Scored) | the benchmark gives no command |
| 5.8 | Ensure the HTTP TRACE Method Is Disabled (Scored) | the benchmark gives no command |
| 5.9 | Ensure Old HTTP Protocol Versions Are Disallowed (Scored) | the benchmark gives no command |
| 5.10 | Ensure Access to .ht* Files Is Restricted (Scored) | the benchmark gives no command |
| 5.12 | Ensure IP Address Based Requests Are Disallowed (Scored) | the benchmark gives no command |
| 5.13 | Ensure the IP Addresses for Listening for Requests Are Specified (Scored) | the benchmark gives no command |
| 5.14 | Ensure Browser Framing Is Restricted (Scored) | the benchmark gives no command |
| 6.1 | Ensure the Error Log Filename and Severity Level Are Configured Correctly (Scored) | the benchmark gives no command |
| 6.2 | Ensure a Syslog Facility Is Configured for Error Logging (Scored) | the benchmark gives no command |
| 6.3 | Ensure the Server Access Log Is Configured Correctly (Scored) | the benchmark gives no command |
| 6.5 | Ensure Applicable Patches Are Applied (Scored) | the benchmark gives no command |
| 6.6 | Ensure ModSecurity Is Installed and Enabled (Scored) | the benchmark gives no command |
| 6.7 | Ensure the OWASP ModSecurity Core Rule Set Is Installed and Enabled (Scored) | the benchmark gives no command |
| 7.3 | Ensure the Server's Private Key Is Protected (Scored) | the benchmark gives no command |
| 7.4 | Ensure Weak SSL Protocols Are Disabled (Scored) | the benchmark gives no command |
| 7.5 | Ensure Weak SSL/TLS Ciphers Are Disabled (Scored) | the benchmark gives no command |
| 7.6 | Ensure Insecure SSL Renegotiation Is Not Enabled (Scored) | the benchmark gives no command |
| 7.7 | Ensure SSL Compression is Not Enabled (Scored) | the benchmark gives no command |
| 7.8 | Ensure Medium Strength SSL/TLS Ciphers Are Disabled (Scored) | the benchmark gives no command |
| 7.9 | Ensure All Web Content is Accessed via HTTPS (Scored) | the benchmark gives no command |
| 7.11 | Ensure HTTP Strict Transport Security Is Enabled (Scored) | the benchmark gives no command |
| 7.12 | Ensure Only Cipher Suites That Provide Forward Secrecy Are Enabled (Scored) | the benchmark gives no command |
| 8.1 | Ensure ServerTokens is Set to 'Prod' or 'ProductOnly' (Scored) | the benchmark gives no command |
| 8.2 | Ensure ServerSignature Is Not Enabled (Scored) | the benchmark gives no command |
| 8.4 | Ensure ETag Response Header Fields Do Not Include Inodes (Scored) | the benchmark gives no command |
| 9.1 | Ensure the TimeOut Is Set Properly (Scored) | the benchmark gives no command |
| 9.2 | Ensure KeepAlive Is Enabled (Scored) | the benchmark gives no command |
| 9.3 | Ensure MaxKeepAliveRequests Is Set Properly (Scored) | the benchmark gives no command |
| 9.4 | Ensure the KeepAliveTimeout Is Set Properly (Scored) | the benchmark gives no command |
| 9.5 | Ensure the Timeout Limits for Request Headers is Set to 40 or Less (Scored) | the benchmark gives no command |
| 9.6 | Ensure Timeout Limits for the Request Body Are Set Properly (Scored) | the benchmark gives no command |
| 10.1 | Ensure the LimitRequestLine directive is Set to 512 or less (Scored) | the benchmark gives no command |
| 10.2 | Ensure the LimitRequestFields Directive is Set to 100 or Less (Scored) | the benchmark gives no command |
| 10.3 | Ensure the LimitRequestFieldsize Directive is Set to 1024 or Less (Scored) | the benchmark gives no command |
| 10.4 | Ensure the LimitRequestBody Directive is Set to 102400 or Less (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
