# CIS NGINX Benchmark v3.1.0

Working files for the CIS NGINX Benchmark v3.1.0.

> [!NOTE]
> This is the German edition (Deutsch) of the benchmark, so the titles and text are in German. The English edition is not in this repo yet.

## Files

| File | What it is |
| --- | --- |
| `CIS_NGINX_Benchmark_v3.1.0_DEU_GER.xlsx` | All 44 recommendations with their audit and remediation details |
| `CIS_NGINX_Benchmark_v3.1.0_DEU_GER.json` | The same recommendations as JSON |
| `l1_nginx_v3.sh` | Shell script: 0 ready to run, 16 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 37 |
| L2 | 7 |

## Requirements

- Run it on the computer where NGINX is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_nginx_v3.sh --show                 # list the settings and their commands
sudo ./l1_nginx_v3.sh --apply           # run the ready settings
sudo ./l1_nginx_v3.sh --apply --only ID # run one setting, also a review one
./l1_nginx_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_nginx_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (16)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2.2 | Sicherstellen, dass das neueste Softwarepaket installiert ist. (Manual) | CIS marks it as Manual |
| 2.2.1 | Sicherstellen, dass NGINX unter einem unprivilegierten, dedizierten Systemkonto ausgeführt wird (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 2.2.3 | Sicherstellen, dass das NGINX-Systemkonto eine ungültige Shell aufweist (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 2.3.1 | Sicherstellen, dass NGINX-Verzeichnisse und -Dateien root gehören (Manual) | CIS marks it as Manual |
| 2.3.2 | Sicherstellen, dass der Zugriff auf NGINX-Verzeichnisse und -Dateien eingeschränkt ist (Manual) | CIS marks it as Manual |
| 2.3.3 | Sicherstellen, dass die NGINX-Prozess-ID-Datei (`PID`) abgesichert ist (Manual) | CIS marks it as Manual |
| 2.5.3 | Sicherstellen, dass das Bereitstellen versteckter Dateien deaktiviert ist (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it uses example details, such as a company name or email, to replace with your own |
| 3.3 | Sicherstellen, dass Error-Logging aktiviert und auf den Log- Level `info` gesetzt ist (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 4.1.2 | Sicherstellen, dass ein vertrauenswürdiges Zertifikat und eine Vertrauenskette installiert sind (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 4.1.3 | Sicherstellen, dass die Berechtigungen privater Schlüssel eingeschränkt sind (Manual) | CIS marks it as Manual |
| 4.1.4 | Sicherstellen, dass nur moderne TLS-Protokolle verwendet werden (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 4.1.7 | Sicherstellen, dass Online Certificate Status Protocol (OCSP)-Stapling aktiviert ist (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 4.1.8 | Sicherstellen, dass HTTP Strict Transport Security (HSTS) aktiviert ist (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 4.1.9 | Sicherstellen, dass Upstream-Server-Traffic mit einem Client-Zertifikat authentifiziert wird (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 4.1.11 | Sicherstellen, dass Secure Session Resumption aktiviert ist (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3 | Sicherstellen, dass die maximale Puffergröße für URIs definiert ist (Manual) | CIS marks it as Manual |

## Not in the scripts (28)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Sicherstellen, dass NGINX installiert ist. (Manual) | the benchmark gives no command |
| 1.2.1 | Sicherstellen, dass die Paketmanager-Repositories ordnungsgemäß konfiguriert sind. (Manual) | the benchmark gives no command |
| 2.1.1 | Sicherstellen, dass nur erforderliche dynamische Module geladen werden. (Manual) | the benchmark gives no command |
| 2.2.2 | Sicherstellen, dass das NGINX-Systemkonto gesperrt ist (Manual) | the benchmark gives no command |
| 2.4.1 | Sicherstellen, dass NGINX für Netzwerkverbindungen nur auf autorisierten Ports lauscht (Manual) | the benchmark gives no command |
| 2.4.2 | Sicherstellen, dass Anfragen für unbekannte Hostnamen abgelehnt werden (Manual) | the benchmark gives no command |
| 2.4.3 | Sicherstellen, dass `keepalive_timeout` auf 10 Sekunden oder weniger, aber nicht auf 0 gesetzt ist (Manual) | the benchmark gives no command |
| 2.4.4 | Sicherstellen, dass `send_timeout` auf 10 Sekunden oder weniger, aber nicht auf 0 gesetzt ist (Manual) | the benchmark gives no command |
| 2.5.1 | Sicherstellen, dass die `server_tokens`-Direktive auf `off` gesetzt ist (Manual) | the benchmark gives no command |
| 2.5.2 | Stellen Sie sicher, dass Standard-Fehlerseiten und index.html-Seiten keine Verweise auf NGINX enthalten (Manual) | the benchmark gives no command |
| 2.5.4 | Sicherstellen, dass der NGINX-Reverse-Proxy keine Information Disclosure ermöglicht (Manual) | the benchmark gives no command |
| 3.1 | Sicherstellen, dass eine detaillierte Protokollierung aktiviert ist (Manual) | the benchmark gives no command |
| 3.2 | Sicherstellen, dass Access Logs aktiviert sind (Manual) | the benchmark gives no command |
| 3.4 | Sicherstellen, dass Proxys Quell-IP-Informationen weitergeben (Manual) | the benchmark gives no command |
| 4.1.1 | Sicherstellen, dass HTTP auf HTTPS umgeleitet wird (Manual) | the benchmark gives no command |
| 4.1.5 | Schwache Cipher deaktivieren (Manual) | the benchmark gives no command |
| 4.1.6 | Bewusstsein für neue Diffie-Hellman-Parameter in TLS 1.3 sicherstellen (Manual) | the benchmark gives no command |
| 4.1.10 | Sicherstellen, dass dem Zertifikat des Upstream-Servers vertraut wird (Manual) | the benchmark gives no command |
| 4.1.12 | Sicherstellen, dass HTTP/3.0 verwendet wird (Manual) | the benchmark gives no command |
| 5.1.1 | Sicherstellen, dass "allow"- und "deny"-Filter den Zugriff auf bestimmte IP-Adressen beschränken (Manual) | the benchmark gives no command |
| 5.1.2 | Sicherstellen, dass nur zugelassene HTTP-Methoden erlaubt sind (Manual) | the benchmark gives no command |
| 5.2.1 | Sicherstellen, dass die Timeout-Werte für das Lesen von Client-Header und -Body korrekt gesetzt sind (Manual) | the benchmark gives no command |
| 5.2.2 | Sicherstellen, dass die maximale Request-Body-Größe korrekt gesetzt ist (Manual) | the benchmark gives no command |
| 5.2.4 | Sicherstellen, dass die Anzahl der Verbindungen pro IP- Adresse begrenzt ist (Manual) | the benchmark gives no command |
| 5.2.5 | Sicherstellen, dass Rate-Limits pro IP-Adresse festgelegt sind (Manual) | the benchmark gives no command |
| 5.3.1 | Sicherstellen, dass der X-Content-Type-Options-Header konfiguriert und aktiviert ist (Manual) | the benchmark gives no command |
| 5.3.2 | Sicherstellen, dass die Content Security Policy (CSP) aktiviert und ordnungsgemäß konfiguriert ist (Manual) | the benchmark gives no command |
| 5.3.3 | Sicherstellen, dass die Referrer-Policy aktiviert und ordnungsgemäß konfiguriert ist (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
