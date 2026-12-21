# CIS Apache Tomcat 10 Benchmark v1.1.0 (archived)

Working files for the CIS Apache Tomcat 10 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Apache_Tomcat_10_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 62 recommendations with their audit and remediation details |
| `CIS_Apache_Tomcat_10_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_apache_tomcat_10_v1.sh` | Shell script: 0 ready to run, 18 to review first |
| `l2_apache_tomcat_10_v1.sh` | Shell script: 0 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 39 |
| L2 | 23 |

## Requirements

- Run it on the computer where Apache Tomcat 10 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apache_tomcat_10_v1.sh --show                 # list the settings and their commands
sudo ./l1_apache_tomcat_10_v1.sh --apply           # run the ready settings
sudo ./l1_apache_tomcat_10_v1.sh --apply --only ID # run one setting, also a review one
./l1_apache_tomcat_10_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apache_tomcat_10_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (24)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Remove extraneous files and directories (Manual) | CIS marks it as Manual; it uses a value that you have to set first; it restarts the computer or removes data |
| 2.1 | Alter the Advertised server.info String (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 2.2 | Alter the Advertised server.number String (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 2.3 | Alter the Advertised server.built Date (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 2.7 | Ensure Sever Header is Modified To Prevent Information Disclosure (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 4.1 | Restrict access to $CATALINA_HOME (Automated) | it uses a value that you have to set first |
| 4.2 | Restrict access to $CATALINA_BASE (Automated) | it uses a value that you have to set first |
| 4.3 | Restrict access to Tomcat configuration directory (Automated) | it uses a value that you have to set first |
| 4.4 | Restrict access to Tomcat logs directory (Automated) | it uses a value that you have to set first |
| 4.5 | Restrict access to Tomcat temp directory (Automated) | it uses a value that you have to set first |
| 4.6 | Restrict access to Tomcat bin directory (Automated) | it uses a value that you have to set first |
| 4.7 | Restrict access to Tomcat web application directory (Automated) | it uses a value that you have to set first |
| 4.8 | Restrict access to Tomcat catalina.properties (Automated) | it uses a value that you have to set first |
| 4.9 | Restrict access to Tomcat catalina.policy (Automated) | it uses a value that you have to set first |
| 4.10 | Restrict access to Tomcat context.xml (Automated) | it uses a value that you have to set first |
| 4.11 | Restrict access to Tomcat logging.properties (Automated) | it uses a value that you have to set first |
| 4.12 | Restrict access to Tomcat server.xml (Automated) | it uses a value that you have to set first |
| 4.13 | Restrict access to Tomcat tomcat-users.xml (Automated) | it uses a value that you have to set first |
| 4.14 | Restrict access to Tomcat web.xml (Automated) | it uses a value that you have to set first |
| 4.15 | Restrict access to jaspic-providers.xml (Automated) | it uses a value that you have to set first |
| 7.4 | Ensure directory in context.xml is a secure location (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 7.6 | Ensure directory in logging.properties is a secure location (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.1 | Starting Tomcat with Security Manager (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 10.5 | Rename the manager application (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (38)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | Disable Unused Connectors (Manual) | the benchmark gives no command |
| 2.4 | Disable X-Powered-By HTTP Header and Rename the Server Value for all Connectors (Automated) | the benchmark gives no command |
| 2.5 | Disable client facing Stack Traces (Manual) | the benchmark gives no command |
| 2.6 | Turn off TRACE (Manual) | the benchmark gives no command |
| 3.1 | Set a nondeterministic Shutdown command value (Automated) | the benchmark gives no command |
| 3.2 | Disable the Shutdown port (Automated) | the benchmark gives no command |
| 5.1 | Use secure Realms (Manual) | the benchmark gives no command |
| 5.2 | Use LockOut Realms (Manual) | the benchmark gives no command |
| 6.1 | Setup Client-cert Authentication (Manual) | the benchmark gives no command |
| 6.2 | Ensure SSLEnabled is set to True for Sensitive Connectors (Automated) | the benchmark gives no command |
| 6.3 | Ensure scheme is set accurately (Automated) | the benchmark gives no command |
| 6.4 | Ensure secure is set to true only for SSL-enabled Connectors (Manual) | the benchmark gives no command |
| 6.5 | Ensure 'sslProtocol' is Configured Correctly for Secure Connectors (Manual) | the benchmark gives no command |
| 7.1 | Application specific logging (Manual) | the benchmark gives no command |
| 7.2 | Specify file handler in logging.properties files (Automated) | the benchmark gives no command |
| 7.3 | Ensure className is set correctly in context.xml (Manual) | the benchmark gives no command |
| 7.5 | Ensure pattern in context.xml is correct (Manual) | the benchmark gives no command |
| 8.1 | Restrict runtime access to sensitive packages (Manual) | the benchmark gives no command |
| 9.2 | Disabling auto deployment of applications (Automated) | the benchmark gives no command |
| 9.3 | Disable deploy on startup of applications (Automated) | the benchmark gives no command |
| 10.1 | Ensure Web content directory is on a separate partition from the Tomcat system files (Manual) | the benchmark gives no command |
| 10.2 | Restrict access to the web administration application (Automated) | the benchmark gives no command |
| 10.3 | Restrict manager application (Manual) | the benchmark gives no command |
| 10.4 | Force SSL when accessing the manager application via HTTP (Manual) | the benchmark gives no command |
| 10.6 | Enable strict servlet Compliance (Manual) | the benchmark gives no command |
| 10.7 | Turn off session facade recycling (Manual) | the benchmark gives no command |
| 10.8 | Do not allow additional path delimiters (Manual) | the benchmark gives no command |
| 10.9 | Configure connectionTimeout (Automated) | the benchmark gives no command |
| 10.10 | Configure maxHttpHeaderSize (Automated) | the benchmark gives no command |
| 10.11 | Force SSL for all applications (Automated) | the benchmark gives no command |
| 10.12 | Do not allow symbolic linking (Manual) | the benchmark gives no command |
| 10.13 | Do not run applications as privileged (Automated) | the benchmark gives no command |
| 10.14 | Do not allow cross context requests (Automated) | the benchmark gives no command |
| 10.15 | Do not resolve hosts on logging valves (Automated) | the benchmark gives no command |
| 10.16 | Enable memory leak listener (Automated) | the benchmark gives no command |
| 10.17 | Setting Security Lifecycle Listener (Manual) | the benchmark gives no command |
| 10.18 | Use the logEffectiveWebXml and metadata-complete settings for deploying applications in production (Manual) | the benchmark gives no command |
| 10.19 | Ensure Manager Application Passwords are Encrypted (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
