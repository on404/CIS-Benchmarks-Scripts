# Remediation steps - CIS NGINX Benchmark v3.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Sicherstellen, dass NGINX installiert ist. (Manual)

Level: L1

Installieren oder aktualisieren Sie NGINX auf die Version 1.28.0 oder höher.
Hinweis: Offizielle Pakete von nginx.org (siehe Empfehlung 1.2.1) enthalten diese
Module in der Regel standardmäßig. Bei selbst kompilierten Versionen (Custom Builds)
müssen diese explizit aktiviert werden.

## 1.2.1 Sicherstellen, dass die Paketmanager-Repositories ordnungsgemäß konfiguriert sind. (Manual)

Level: L1

Konfigurieren Sie Ihren Paketmanager so, dass ein vertrauenswürdiges Repository
verwendet wird, welches Ihre Versionsanforderungen erfüllt.
So aktivieren Sie das offizielle NGINX-Repository (empfohlen für HTTP/3-
Unterstützung): Befolgen Sie die Anweisungen unter nginx.org/en/linux_packages.html
für Ihre spezifische Distribution. Dies umfasst in der Regel das Hinzufügen des NGINX-
Signaturschlüssels und das Erstellen einer Repository-Konfigurationsdatei.

## 1.2.2 Sicherstellen, dass das neueste Softwarepaket installiert ist. (Manual)

Level: L1

Um das neueste NGINX-Paket zu installieren, führen Sie den folgenden Befehl aus
(Beispiel):
Redhat:

```text
dnf update nginx -y
```

## 2.1.1 Sicherstellen, dass nur erforderliche dynamische Module geladen werden. (Manual)

Level: L1

Für dynamische Module:
Öffnen Sie die Hauptkonfigurationsdatei (/etc/nginx/nginx.conf) oder die
entsprechende Include-Datei (z. B. unter /etc/nginx/modules-enabled/).
Kommentieren oder entfernen Sie die Direktive load_module für jedes Modul, das
nicht zwingend notwendig ist.
Für statische Module:
Da statische Module aus vorkompilierten Paketen nicht entfernt werden können, stellen
Sie sicher, dass deren zugehörige Direktiven in Ihrer Konfiguration nicht verwendet
werden. Wenn ein bestimmtes statisches Modul ein kritisches Risiko für Ihre Umgebung
darstellt, müssen Sie auf eine selbst kompilierte Version oder eine andere Paketvariante
ausweichen, die dieses Modul ausschließt.

## 2.2.1 Sicherstellen, dass NGINX unter einem unprivilegierten, dedizierten Systemkonto ausgeführt wird (Manual)

Level: L1

1. Benutzer erstellen/härten (falls nicht vorhanden):
Falls kein Benutzer existiert, erstellen Sie einen Systembenutzer ohne Login-Shell:

```text
useradd -r -d /var/cache/nginx -s /sbin/nologin nginx
```

2. NGINX konfigurieren:
Konfigurieren Sie die user-Direktive im Main-Kontext der Datei nginx.conf:

```text
user nginx;
```

3. Benutzerkonto sperren:
Stellen Sie sicher, dass das Konto nicht für Anmeldungen verwendet werden kann:

```text
usermod -s /sbin/nologin nginx
usermod -L nginx
```

## 2.2.2 Sicherstellen, dass das NGINX-Systemkonto gesperrt ist (Manual)

Level: L1

Sperren Sie das Konto mit dem passwd-Befehl:

```text
passwd -l nginx
```

(nginx durch das tatsächliche Systemkonto ersetzen, der in Schritt 1 gefunden wurde)

## 2.2.3 Sicherstellen, dass das NGINX-Systemkonto eine ungültige Shell aufweist (Manual)

Level: L1

Ändern Sie die Login-Shell für den identifizierten Benutzer auf /sbin/nologin:

```text
usermod -s /sbin/nologin nginx
```

(nginx durch den tatsächlichen Benutzer ersetzen)

## 2.3.1 Sicherstellen, dass NGINX-Verzeichnisse und -Dateien root gehören (Manual)

Level: L1

Setzen Sie den Eigentümer des NGINX-Konfigurationsverzeichnisses und dessen
Dateien auf root:

```text
chown -R root:root /etc/nginx
```

(/etc/nginx durch den tatsächlichen Konfigurationspfad ersetzen, falls dieser
abweicht)
Hinweis: Stellen Sie sicher, dass dadurch der Zugriff auf bestimmte Dateien nicht
unterbrochen wird, falls Sie ein benutzerdefiniertes Setup verwenden, bei dem externe
Prozesse entsprechenden Schreibzugriff benötigen.

## 2.3.2 Sicherstellen, dass der Zugriff auf NGINX-Verzeichnisse und -Dateien eingeschränkt ist (Manual)

Level: L1

Um den Zugriff auf das NGINX-Konfigurationsverzeichnis und dessen Dateien
einzuschränken, führen Sie die folgenden Befehle aus:
1. Verzeichnisse einschränken (750):
Dem Eigentümer (root) vollen Zugriff erlauben, der Gruppe lesen/ausführen, anderen
den Zugriff verweigern.

```text
find /etc/nginx -type d -exec chmod 750 {} +
```

2. Dateien einschränken (640): Dem Eigentümer (root) lesen/schreiben erlauben,
der Eigentümergruppe lesen, anderen den Zugriff verweigern.

```text
find /etc/nginx -type f -exec chmod 640 {} +
```

Hinweis: Private Schlüssel (z. B. .key-Dateien) erfordern noch restriktivere
Berechtigungen (400 oder 600) und sollten separat behandelt oder hier manuell
verifiziert werden.

## 2.3.3 Sicherstellen, dass die NGINX-Prozess-ID-Datei (`PID`) abgesichert ist (Manual)

Level: L1

Setzen Sie die korrekte Eigentümerschaft und die korrekten Berechtigungen für die
PID-Datei (Pfad nach Bedarf ersetzen):

```text
chown root:root /run/nginx.pid
chmod 644       /run/nginx.pid
```

## 2.4.1 Sicherstellen, dass NGINX für Netzwerkverbindungen nur auf autorisierten Ports lauscht (Manual)

Level: L1

Entfernen oder kommentieren Sie alle listen-Direktiven aus, die an nicht zugelassene
Ports binden.
Für HTTP/3 (QUIC)-Support: Stellen Sie sicher, dass Sie UDP-Port 443 zusätzlich zu
TCP-Port 443 ausdrücklich zulassen und konfigurieren.

```text
server {
    # Standard HTTPS (TCP)
    listen 443 ssl;
    # HTTP/3 (UDP)
    listen 443 quic reuseport;
    # ... SSL/TLS-Konfiguration ...
}
```

## 2.4.2 Sicherstellen, dass Anfragen für unbekannte Hostnamen abgelehnt werden (Manual)

Level: L1

Konfigurieren Sie einen "Catch-All" Standard server-Block als ersten Block in Ihrer
Konfiguration (oder markieren Sie ihn explizit mit default_server).
Konfigurationsbeispiel (moderner Standard mit TLS/HTTP3):

```text
server {
    # Auf Standardports für IPv4 und IPv6 lauschen
    listen      80  default_server;
    listen [::]:80  default_server;
    # Auf HTTPS (TCP) und QUIC (UDP) lauschen
    listen      443 ssl  default_server;
    listen [::]:443 ssl  default_server;
    listen      443 quic default_server;
    listen [::]:443 quic default_server;
    # SSL-Handshake für unbekannte Domains ablehnen (verhindert Cert Leakage)
    ssl_reject_handshake on;
    # Catch-All-Name
    server_name _;
    # Verbindung ohne Antwort schließen (nicht standardisierter Code 444)
    return 444;
}
```

Nachdem dieser Block hinzugefügt wurde, stellen Sie sicher, dass alle Ihre gültigen
Anwendungen eigene server-Blöcke mit expliziten server_name-Direktiven
aufweisen.

## 2.4.3 Sicherstellen, dass `keepalive_timeout` auf 10 Sekunden oder weniger, aber nicht auf 0 gesetzt ist (Manual)

Level: L1

Suchen Sie den http- oder server-Block Ihrer NGINX-Konfiguration und fügen Sie
die keepalive_timeout-Direktive hinzu. Setzen Sie sie auf 10 Sekunden oder
weniger, aber nicht auf 0. Dieser Beispielbefehl setzt sie auf 10 Sekunden:

```text
keepalive_timeout 10;
```

## 2.4.4 Sicherstellen, dass `send_timeout` auf 10 Sekunden oder weniger, aber nicht auf 0 gesetzt ist (Manual)

Level: L1

Suchen Sie den http- oder server-Block Ihrer NGINX-Konfiguration und fügen Sie
die send_timeout-Direktive hinzu. Setzen Sie sie auf 10 Sekunden oder weniger,
aber nicht auf 0.

```text
send_timeout   10;
```

## 2.5.1 Sicherstellen, dass die `server_tokens`-Direktive auf `off` gesetzt ist (Manual)

Level: L1

Deaktivieren Sie die Versionsoffenlegung global, indem Sie diese Direktive zum http-
Block in /etc/nginx/nginx.conf hinzufügen:

```text
http {
    ...
    server_tokens        off;
    ...
}
```

## 2.5.2 Stellen Sie sicher, dass Standard-Fehlerseiten und index.html-Seiten keine Verweise auf NGINX enthalten (Manual)

Level: L1

Anstatt die Standarddateien zu bearbeiten (die durch Paket-Updates überschrieben
werden können), konfigurieren Sie NGINX so, dass individuelle Fehlerseiten verwendet
werden.
1. Individuelle Fehlerseiten erstellen:
Erstellen Sie ein Verzeichnis (z. B. /var/www/html/errors) und legen Sie dort
generische HTML-Dateien ab (z. B. 404.html, 50x.html) ohne NGINX-Branding.
2. NGINX konfigurieren:
Fügen Sie die error_page-Direktive zu Ihren http- oder server-Blöcken hinzu:

```text
error_page 404 /404.html;
error_page 500 502 503 504 /50x.html;
location = /50x.html {
    root /var/www/html/errors;
    internal;
}
```

## 2.5.3 Sicherstellen, dass das Bereitstellen versteckter Dateien deaktiviert ist (Manual)

Level: L1

Um den Zugriff auf versteckte Dateien einzuschränken, fügen Sie den folgenden
Konfigurationsblock innerhalb jedes server-Blocks hinzu.
Option A: Direkte Konfiguration
Platzieren Sie diesen Block direkt im jeweiligen server-Abschnitt:

```text
# Let's-Encrypt-Validierung erlauben (muss vor der Deny-Regel stehen)
location ^~ /.well-known/acme-challenge/ {
    allow all;
    default_type "text/plain";
}
# Zugriff auf alle anderen versteckten Dateien verweigern
location ~ /\. {
    deny all;
    return 404;
}
```

Option B: Verwendung eines gemeinsamen Snippets (empfohlen)
Erstellen Sie eine wiederverwendbare Snippet-Datei (z. B.
/etc/nginx/snippets/deny-hidden.conf), die die oben genannten Regeln
enthält, und binden Sie diese im jeweiligen server-Abschnitt ein:
1. Erstellen Sie /etc/nginx/snippets/deny-hidden.conf mit dem Inhalt aus
Option A.
2. Sicherheitsprüfung: Stellen Sie sicher, dass die neue Datei restriktive
Berechtigungen hat (Eigentümer: root:root, Modus: 640), wie in Empfehlung
2.3.2 beschrieben.
3. Fügen Sie die Include-Direktive zum jeweiligen server-Abschnitt hinzu:

```text
server {
    # Modernes Setup für HTTP/3 (QUIC) und HTTP/2
    listen 443 ssl;            # TCP für HTTP/1.1 & HTTP/2
    listen 443 quic reuseport; # UDP für HTTP/3
    http2 on;                  # HTTP/2 explizit aktivieren (seit NGINX 1.25.1)
    server_name example.com;
    include /etc/nginx/snippets/deny-hidden.conf;
    # ... restliche Konfiguration
}
```

## 2.5.4 Sicherstellen, dass der NGINX-Reverse-Proxy keine Information Disclosure ermöglicht (Manual)

Level: L1

Konfigurieren Sie NGINX so, dass es die sensiblen Header entfernt. Die Direktive hängt
vom Upstream-Protokoll ab (HTTP-Proxy vs. FastCGI).
Für Standard-Reverse-Proxy (proxy_pass):
Fügen Sie die folgenden Direktiven zu Ihrem http-, server- oder location-Block
hinzu:

```text
proxy_hide_header X-Powered-By;
proxy_hide_header Server;
```

Für PHP/FastCGI (fastcgi_pass):
Wenn Sie FastCGI verwenden (z. B. für PHP-FPM), verwenden Sie stattdessen die
Direktive fastcgi_hide_header:

```text
fastcgi_hide_header X-Powered-By;
```

## 3.1 Sicherstellen, dass eine detaillierte Protokollierung aktiviert ist (Manual)

Level: L1

Definieren Sie ein detailliertes Log-Format im http-Block von
/etc/nginx/nginx.conf. Die Verwendung des JSON-Formats wird für die
Kompatibilität mit modernen SIEM-Werkzeugen ausdrücklich empfohlen.
Empfohlene Konfiguration (JSON):

```text
http {
    log_format main_access_json escape=json '{'
      '"timestamp":         "$time_iso8601",'
      '"remote_addr":       "$remote_addr",'
      '"remote_user":       "$remote_user",'
      '"server_name":       "$server_name",'
      '"request_method":    "$request_method",'
      '"request_uri":       "$request_uri",'
      '"status":            $status,'
      '"body_bytes_sent":   $body_bytes_sent,'
      '"http_referer":      "$http_referer",'
      '"http_user_agent":   "$http_user_agent",'
      '"x_forwarded_for":   "$http_x_forwarded_for",'
      '"request_id":        "$request_id"'
    '}';
    # Format global oder pro Server anwenden
    access_log /var/log/nginx/access.json main_access_json;
}
```

Legacy-Konfiguration (textbasiert):
Wenn JSON nicht realisierbar ist, stellen Sie sicher, dass das Textformat alle
erforderlichen Felder erfasst:

```text
log_format main_detailed '$remote_addr - $remote_user [$time_local] '
                         '"$request" $status $body_bytes_sent '
                         '"$http_referer" "$http_user_agent" '
                         '"$http_x_forwarded_for"';
```

## 3.2 Sicherstellen, dass Access Logs aktiviert sind (Manual)

Level: L1

Aktivieren Sie die Zugriffsprotokollierung im http-Block, um einen sicheren globalen
Standard zu setzen, oder konfigurieren Sie diese explizit innerhalb bestimmter server-
Blöcke. Es wird empfohlen, das detaillierte Log-Format aus Empfehlung 3.1 zu
verwenden.
Konfigurationsbeispiel:

```text
http {
    # Globale Protokollierung mit dem detaillierten JSON-Format aus Empfehlung 3.1 aktivieren
    access_log /var/log/nginx/access.json main_access_json;
    server {
        # Erbt die globale Log-Einstellung oder kann überschrieben werden:
        access_log /var/log/nginx/example.com.access.json main_access_json;
        location / {
            # ...
        }
        # Ausnahme: Protokollierung für favicon deaktivieren, um Rauschen zu reduzieren (optional)
        location = /favicon.ico {
            access_log    off;
            log_not_found off;
        }
    }
}
```

## 3.3 Sicherstellen, dass Error-Logging aktiviert und auf den Log- Level `info` gesetzt ist (Manual)

Level: L1

Konfigurieren Sie die error_log-Direktive im main-Kontext (am Anfang der
nginx.conf), um operative Ereignisse zu erfassen.
Konfigurationsbeispiel:

```text
# Fehler mit dem Level 'notice' in eine bestimmte Datei protokollieren
error_log /var/log/nginx/error.log notice;
http {
    # ...
}
```

Hinweis: Der spezifische Logging-Level sollte mit der "Monitoring and Logging"-
Richtlinie des Unternehmens abgestimmt sein und den Bedarf an forensischen Details
gegenüber Speicher- und Verarbeitungskosten abwägen. Typischerweise wird info
oder notice empfohlen.

## 3.4 Sicherstellen, dass Proxys Quell-IP-Informationen weitergeben (Manual)

Level: L1

Konfigurieren Sie NGINX so, dass Client-IP-Informationen in Ihren server- oder
location-Blöcken weitergegeben werden, in denen proxy_pass verwendet wird.

```text
location / {
    # 'https' für Zero-Trust-Umgebungen verwenden (erfordert proxy_ssl_verify-Konfiguration)
    # 'http'  für standardmäßiges TLS-Offloading verwenden (Upstream-Traffic ist unverschlüsselt)
    proxy_pass <protocol>://example_backend_application;
    # Standard-Header: Hängt die Client-IP an die Liste der Proxys an
    proxy_set_header X-Forwarded-For   $proxy_add_x_forwarded_for;
    # NGINX-spezifischer Header: Setzt die direkte Client-IP (nützlich für Apps, die einen einzelnen Wert erwarten)
    proxy_set_header X-Real-IP         $remote_addr;
    # Empfohlen: Protokoll weitergeben (http vs. https)
    proxy_set_header X-Forwarded-Proto $scheme;
}
```

## 4.1.1 Sicherstellen, dass HTTP auf HTTPS umgeleitet wird (Manual)

Level: L1

Bearbeiten Sie die Konfigurationsdatei Ihres Webservers oder Proxys, um alle
unverschlüsselten lauschenden Ports, wie etwa Port 80, mittels return-Direktive auf
HTTPS umzuleiten (cisecurity.org wird als beispielhafter Servername verwendet).

```text
server {
listen 80;
server_name cisecurity.org;
return 301 https://$host$request_uri;
}
```

## 4.1.2 Sicherstellen, dass ein vertrauenswürdiges Zertifikat und eine Vertrauenskette installiert sind (Manual)

Level: L1

Verwenden Sie das folgende Verfahren, um ein Zertifikat und dessen signierte
Zertifikatskette auf Ihrem Webserver, Load Balancer oder Proxy zu installieren.
Schritt 1: Erstellen Sie den privaten Schlüssel (Private Key) des Servers und eine
Zertifikatsignierungsanfrage (Certificate Signing Request, CSR).
Der folgende Befehl erstellt den privaten Schlüssel Ihres Zertifikats mit einer
Schlüssellänge von 4096 Bit. Er gibt zudem Ihre Zertifikatsignierungsanfrage in der
Datei nginx.csr in Ihrem aktuellen Arbeitsverzeichnis aus.

```text
openssl req -new -newkey rsa:4096 -keyout nginx.key -out nginx.csr
```

Geben Sie die folgenden Informationen zu Ihrem privaten Schlüssel ein:

```text
Country Name (2 letter code) [XX]: Ihr Land
State or Province Name (full name) []: Ihr Bundesland
Locality Name (eg, city) [Default City]: Ihre Stadt
Organization Name (eg, company) [Default Company Ltd]: Ihr Unternehmen Organizational Unit Name (eg, section) []: Ihre Abteilung
Common Name (eg, your name or your server's hostname) []: Der DNS-Name Ihres Servers
Email Address []: Ihre E-Mail-Adresse
```

Schritt 2: Beziehen Sie ein signiertes Zertifikat von Ihrer Zertifizierungsstelle.
Stellen Sie der Zertifizierungsstelle Ihrer Wahl Ihre Zertifikatsignierungsanfrage zur
Verfügung. Befolgen Sie die Signierungsverfahren Ihrer Zertifizierungsstelle, um ein
Zertifikat und die Vertrauenskette des Zertifikats zu erhalten. Eine vollständige
Vertrauenskette wird in der Regel im .pem-Format geliefert.
Schritt 3: Installieren Sie das Zertifikat und die signierte Zertifikatskette auf Ihrem
Webserver.
Legen Sie die von Ihrer Zertifizierungsstelle bereitgestellte .pem-Datei im Verzeichnis
Ihrer Wahl ab. Suchen Sie die Schlüsseldatei, die beim Erstellen der
Zertifikatsignierungsanfrage erzeugt wurde. Öffnen Sie die Konfigurationsdatei Ihrer
Website und bearbeiten Sie den TLS-Listener so, dass die Direktiven
ssl_certificate und ssl_certificate_key wie unten gezeigt verwendet
werden. Prüfen Sie außerdem die Include-Dateien innerhalb Ihrer nginx.conf. Dies
sollte Teil des server-Blocks sein.

```text
server {
    listen              443 ssl http2;
    listen              [::]:443 ssl http2;
    ssl_certificate     /etc/nginx/cert.crt;
    ssl_certificate_key /etc/nginx/nginx.key;
    ...
    }
```

Nachdem Sie diese Datei bearbeitet haben, müssen Sie den Systemd-Dienst nginx
neu starten, damit diese Änderungen wirksam werden. Dies kann mit dem folgenden
Befehl erfolgen:

```text
sudo systemctl restart nginx
```

## 4.1.3 Sicherstellen, dass die Berechtigungen privater Schlüssel eingeschränkt sind (Manual)

Level: L1

Führen Sie den folgenden Befehl aus, um übermäßige Berechtigungen für
Schlüsseldateien im Verzeichnis /etc/nginx/ zu entfernen.
Hinweis: Das Verzeichnis /etc/nginx/ sollte durch das tatsächliche Verzeichnis
ersetzt werden, in dem sich Ihre Schlüsseldateien befinden.

```text
find /etc/nginx/ -name '*.key' -exec chmod u-wx,go-rwx {} +
```

## 4.1.4 Sicherstellen, dass nur moderne TLS-Protokolle verwendet werden (Manual)

Level: L1

Führen Sie die folgenden Befehle aus, um Ihre ssl_protocols zu ändern, falls diese
bereits konfiguriert sind. Diese Remediation-Anweisung geht davon aus, dass Ihre
NGINX-Konfigurationsdatei keine Serverkonfigurationen außerhalb von
/etc/nginx/nginx.conf enthält. Möglicherweise müssen Sie auch die include-
Dateien in Ihrer nginx.conf überprüfen, um sicherzustellen, dass dies
ordnungsgemäß implementiert ist.
Webserver:

```text
sed -i "s/ssl_protocols[^;]*;/ssl_protocols TLSv1.3;/" /etc/nginx/nginx.conf
```

Proxy:

```text
sed -i "s/proxy_ssl_protocols[^;]*;/proxy_ssl_protocols TLSv1.3;/" /etc/nginx/nginx.conf
```

Wenn Ihre ssl_protocols noch nicht konfiguriert sind, können Sie dies manuell tun,
indem Sie die Konfigurationsdatei Ihres Webservers oder Proxyservers öffnen und die
Direktiven hinzufügen.
Webserver:

```text
server {
    ssl_protocols TLSv1.3;
}
```

Proxy:

```text
location / {
      proxy_pass          cisecurity.org;
      proxy_ssl_protocols TLSv1.3;
    }
```

## 4.1.5 Schwache Cipher deaktivieren (Manual)

Level: L1

Setzen Sie ssl_protocols TLSv1.3;. Die Direktive ssl_ciphers ist für eine reine
TLS 1.3-Konfiguration nicht erforderlich, da die sicheren Standardwerte der zugrunde
liegenden Kryptobibliothek (z. B. OpenSSL) verwendet werden.

## 4.1.6 Bewusstsein für neue Diffie-Hellman-Parameter in TLS 1.3 sicherstellen (Manual)

Level: L1

Es ist keine Remediation erforderlich. Stellen Sie sicher, dass ssl_protocols
TLSv1.3; gesetzt ist. Die Direktive ssl_dhparam sollte entfernt werden, da sie
obsolet ist.

## 4.1.7 Sicherstellen, dass Online Certificate Status Protocol (OCSP)-Stapling aktiviert ist (Manual)

Level: L1

Befolgen Sie dieses Verfahren, um eine robuste OCSP-Stapling-Konfiguration zu
aktivieren:
1. Fordern Sie bei der Ausstellung eines Zertifikats an, dass die OCSP-Must-
Staple-Erweiterung enthalten ist.
2. Bearbeiten Sie Ihre NGINX-Konfiguration so, dass alle vier erforderlichen
Direktiven enthalten sind. Die Direktive ssl_trusted_certificate muss auf
eine Datei verweisen, die Ihre Root- und Intermediate-Zertifikate enthält. Der
Resolver muss auf einen oder mehrere vertrauenswürdige DNS-Resolver gesetzt
werden.

```text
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
```

## 4.1.8 Sicherstellen, dass HTTP Strict Transport Security (HSTS) aktiviert ist (Manual)

Level: L1

Es ist von entscheidender Bedeutung, HSTS schrittweise bereitzustellen, um zu
vermeiden, dass Benutzer ausgesperrt werden.
Schritt 1: Initialer Rollout (niedrige max-age)
Fügen Sie den HSTS-Header mit einem sehr kurzen max-age hinzu, um zu testen, ob
etwaige Probleme auftreten. Stellen Sie sicher, dass alle Teile Ihrer Website,
einschließlich aller Subdomains, über HTTPS korrekt funktionieren.

```text
# Test mit 5 Minuten
add_header Strict-Transport-Security "max-age=300; includeSubDomains" always;
```

Schritt 2: max-age erhöhen
Sobald Sie sich sicher sind, erhöhen Sie schrittweise das max-age.

```text
# Auf 1 Woche erhöhen
add_header Strict-Transport-Security "max-age=604800; includeSubDomains" always;
```

Schritt 3: Vollständige Bereitstellung (Langes max-age und Preload)
Nach gründlichen Tests (z. B. einen Monat) setzen Sie max-age auf den empfohlenen
finalen Wert von zwei Jahren. Fügen Sie die preload-Direktive hinzu, wenn Sie
beabsichtigen, Ihre Website bei der HSTS-Preload-Liste einzureichen.

```text
# Finale Konfiguration (2 Jahre)
add_header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload" always;
```

Wenn Preloading gewünscht ist, reichen Sie Ihre Domain unter hstspreload.org ein.

## 4.1.9 Sicherstellen, dass Upstream-Server-Traffic mit einem Client-Zertifikat authentifiziert wird (Manual)

Level: L1

Die Implementierung von mTLS erfordert die Konfiguration sowohl auf dem NGINX-
Proxy (dem Client) als auch auf dem Upstream-Server (dem Server). Dieses Beispiel
geht davon aus, dass Sie über eine einfache interne CA verfügen.
Voraussetzung: Eine CA erstellen

```text
# CA-Schlüssel erstellen
openssl genrsa -out my-ca.key 4096
# CA-Zertifikat erstellen
openssl req -x509 -new -nodes -key my-ca.key -sha256 -days 3650 -out my-ca.crt
```

Schritt 1: Den Upstream-Server so konfigurieren, dass Client-Zertifikate
erforderlich sind
Der Upstream-Server muss so konfiguriert werden, dass er Clientzertifikate anfordert
und gegen Ihre CA verifiziert. (Wenn Ihr Upstream ebenfalls NGINX ist, sähe die
Konfiguration wie folgt aus):

```text
# In der Konfiguration des Upstream-Servers
server {
    listen 443 ssl;
    # ... other ssl directives ...
    ssl_client_certificate  /path/to/my-ca.crt; # Die CA für die Verifizierung
    ssl_verify_client on;                       # Ein gültiges Clientzertifikat erfordern
}
```

Schritt 2: Ein Client-Zertifikat für NGINX erstellen und signieren
Erstellen Sie auf Ihrem NGINX-Proxy einen Schlüssel und eine
Zertifikatsignierungsanfrage (Certificate Signing Request, CSR).

```text
# Einen Schlüssel für den NGINX-Proxy erstellen
openssl genrsa -out      nginx-client.key 4096
# CSR erstellen
openssl req    -new -key nginx-client.key -out nginx-client.csr
```

Signieren Sie diesen CSR mit Ihrer CA, um das Client-Zertifikat zu erstellen:

```text
openssl x509  -req -in nginx-client.csr -CA my-ca.crt -CAkey my-ca.key -CAcreateserial -out nginx-client.crt -days 365
```

Schritt 3: NGINX so konfigurieren, dass es sein Client-Zertifikat präsentiert
Verwenden Sie in Ihrer NGINX-Reverse-Proxy-Konfiguration das erzeugte Client-
Zertifikat und den zugehörigen Schlüssel.

```text
# In Ihrem Reverse-Proxy-Location-Block
location /api/ {
    proxy_pass                 https://your-upstream-server;
    # Dieses Client-Zertifikat dem Upstream präsentieren
    proxy_ssl_certificate     /etc/nginx/ssl/nginx-client.crt;
    proxy_ssl_certificate_key /etc/nginx/ssl/nginx-client.key;
}
```

## 4.1.10 Sicherstellen, dass dem Zertifikat des Upstream-Servers vertraut wird (Manual)

Level: L2

Um die Upstream-Validierung sicher zu konfigurieren, müssen Sie das CA-Zertifikat
beziehen, mit dem das Zertifikat Ihres Upstream-Servers signiert wurde.
1. Platzieren Sie das CA-Zertifikat (z. B. upstream_ca.crt) in einem sicheren
Verzeichnis auf dem NGINX-Server (z. B. /etc/nginx/ssl/).
2. Fügen Sie in dem location-Block, der den Datenverkehr weiterleitet, die
folgenden drei Direktiven hinzu. Die Direktive proxy_ssl_name muss mit dem
in der Direktive proxy_pass verwendeten Hostnamen übereinstimmen.

```text
location /api/ {
    proxy_pass                     https://your-upstream-hostname.com;
    # 1. Verifizierung aktivieren
    proxy_ssl_verify               on;
    # 2. Die CA angeben, der für die Verifizierung vertraut wird
    proxy_ssl_trusted_certificate  /etc/nginx/ssl/upstream_ca.crt;
    # 3. Verifizieren, dass der Name des Zertifikats mit dem Hostnamen des Servers übereinstimmt
    proxy_ssl_name                 your-upstream-hostname.com;
}
```

## 4.1.11 Sicherstellen, dass Secure Session Resumption aktiviert ist (Manual)

Level: L1

Stellen Sie sicher, dass ssl_session_tickets nicht auf off gesetzt ist. Der
empfohlene Ansatz besteht darin, die Direktive vollständig zu entfernen, da der
Standardwert on ist.
Wenn die Direktive vorhanden ist, entfernen Sie diese entweder oder setzen Sie sie auf
on:

```text
# ENTFERNEN Sie diese Zeile aus Ihrer Konfiguration:
# ssl_session_tickets off;
# ODER, wenn Sie explizit sein möchten, stellen Sie sicher, dass sie auf ON gesetzt ist (optional):
ssl_session_tickets  on;
```

## 4.1.12 Sicherstellen, dass HTTP/3.0 verwendet wird (Manual)

Level: L2

1. Öffnen Sie die NGINX-server-Konfigurationsdatei.
2. Fügen Sie im Haupt-server-Block Ihrer HTTPS-Site die Direktiven hinzu oder
ändern Sie diese, um HTTP/2 und HTTP/3 zu aktivieren und dessen
Verfügbarkeit bekanntzugeben.
3. Stellen Sie sicher, dass Ihre Firewall UDP-Traffic auf Port 443 erlaubt.

```text
server {
    # 1. HTTP/2 auf dem Standard-TCP-Listener aktivieren
    listen         443      ssl;
    listen         [::]:443 ssl;
    http2          on;
    # 2. HTTP/3 auf dem UDP-Listener aktivieren
    listen         443      quic reuseport;
    listen         [::]:443 quic reuseport;
    http3          on;
    # ... weitere SSL-Direktiven wie ssl_certificate ...
    # 3. Verfügbarkeit von HTTP/3 an Browser signalisieren
    # Das max-age (ma) wird in Sekunden angegeben (z. B. 2 Jahre)
    add_header      Alt-Svc 'h3=":443"; ma=63072000';
    # Für HTTP/3 erforderlich
    ssl_early_data  on;
}
```

## 5.1.1 Sicherstellen, dass "allow"- und "deny"-Filter den Zugriff auf bestimmte IP-Adressen beschränken (Manual)

Level: L2

Identifizieren Sie den spezifischen location-Block, den Sie schützen möchten (z. B.
eine Admin-Login-Seite oder interne Statistiken). Erstellen Sie eine Liste
vertrauenswürdiger Quell-IP-Adressen und Netzwerkbereiche. Fügen Sie für jede
vertrauenswürdige Quelle allow-Direktiven hinzu, gefolgt von einer abschließenden
deny all;-Direktive. NGINX verarbeitet Regeln der Reihe nach und stoppt beim
ersten Treffer.

```text
location /admin_login/ {
    # Erlaubt einen spezifischen Monitoring-Server
    allow 192.168.1.100;
    # Erlaubt den internen Netzwerkbereich des Büros
    allow 10.20.30.0/24;
    # Allen anderen Zugriff auf diese location verweigern
    deny all;
    # ... weitere Direktiven für die Admin-Location, z. B. proxy_pass ...
}
```

## 5.1.2 Sicherstellen, dass nur zugelassene HTTP-Methoden erlaubt sind (Manual)

Level: L1

Es gibt zwei empfohlene Methoden, um HTTP-Verben einzuschränken.
Methode 1 (Bevorzugt): Verwendung von limit_except.
Diese Direktive wurde für diesen Zweck entwickelt und gilt als der sauberste Ansatz. Sie
schränkt alle Methoden ein, mit Ausnahme der aufgelisteten.

```text
location /api_login/ {
    # Nur GET-, HEAD- und POST-Methoden für diese location erlauben.
    limit_except GET HEAD POST {
        deny all;
    }
    # ... weitere Direktiven ...
}
```

Methode 2 (Alternative): Verwendung einer if-Bedingung.
Diese Methode bietet mehr Flexibilität, wie beispielsweise die Rückgabe eines nicht
standardmäßigen Statuscodes wie 444, der die Verbindung einfach schließt, ohne
einen Response-Header zu senden.

```text
location / {
    # Wenn die Request-Methode NICHT GET, HEAD oder POST ist
    if ($request_method !~ ^(GET|HEAD|POST)$) {
        # --> Verbindung sofort schließen.
        return 444;
    }
    # ... weitere Direktiven ...
}
```

## 5.2.1 Sicherstellen, dass die Timeout-Werte für das Lesen von Client-Header und -Body korrekt gesetzt sind (Manual)

Level: L1

Setzen Sie global angemessen niedrige Timeout-Werte in Ihrem http-Block. Wenn
bestimmte location-Blöcke längere Timeouts erfordern (z. B. für Datei-Uploads),
überschreiben Sie diese innerhalb des jeweiligen location-Blocks.
Beispielkonfiguration:

```text
http {
    # Globalen Standardwert auf 15 Sekunden setzen, wodurch der Standardwert von 60s überschrieben wird.
    client_header_timeout 15s;
    client_body_timeout   15s;
    send_timeout          15s;
    server {
        # ... andere Einstellungen ...
        # Diese location verarbeitet große Datei-Uploads und benötigt einen längeren Timeout.
        location /upload {
            client_body_timeout 300s; # Erlaubt 5 Minuten zwischen Leseoperationen für Uploads
            # ...
        }
    }
}
```

## 5.2.2 Sicherstellen, dass die maximale Request-Body-Größe korrekt gesetzt ist (Manual)

Level: L1

Definieren Sie ein restriktives globales Limit im http-Block. Für spezifische
Anwendungsendpunkte, die größere Request-Bodies akzeptieren müssen,
überschreiben Sie diese Direktive innerhalb des entsprechenden location-Blocks.
Beispielkonfiguration:

```text
http {
    # Setzt einen restriktiven globalen Standardwert von 2 Megabyte. Dies verhindert unerwartet große Anfragen an den meisten Endpunkten.
    client_max_body_size 2M;
    server {
        # ...
        # Diese Location verarbeitet API-Anfragen mit potenziell großen JSON-Payloads.
        location /api/v1/data {
            client_max_body_size 10M; # Bis zu 10 MB erlauben
            # ...
        }
        # Diese location ist für große Datei-Uploads vorgesehen.
        location /uploads {
            client_max_body_size 50M; # Bis zu 50 MB erlauben
            # ...
        }
    }
}
```

## 5.2.3 Sicherstellen, dass die maximale Puffergröße für URIs definiert ist (Manual)

Level: L1

Sofern keine spezifische, dokumentierte Anforderung besteht, Header-Größen weiter
einzuschränken, besteht die empfohlene Maßnahme darin, sich auf den sicheren
Standardwert zu verlassen. Wenn Ihre Konfiguration ohne klaren Grund einen zu
restriktiven Wert setzt, entfernen Sie die large_client_header_buffers-Direktive
aus Ihren http- oder server-Blöcken, damit NGINX auf seinen Standardwert
zurückfallen kann.
Remediation-Maßnahme:
Entfernen Sie alle benutzerdefinierten, zu restriktiven
large_client_header_buffers-Zeilen aus Ihren Konfigurationsdateien.

```text
# ENTFERNEN SIE DIESE ZEILE, falls sie ohne guten Grund vorhanden ist: large_client_header_buffers 2 1k;
```

## 5.2.4 Sicherstellen, dass die Anzahl der Verbindungen pro IP- Adresse begrenzt ist (Manual)

Level: L2

Definieren Sie zunächst eine Shared-Memory-Zone im http-Block. Wenden Sie
anschließend ein sorgfältig abgewogenes Limit im server- oder location-Kontext
an.
Die Zonengröße verstehen: Der Speicherbedarf für den Key $binary_remote_addr
ist fest (64 Byte auf einem 64-Bit-System). Daher kann 1 Megabyte Zonenspeicher
ungefähr 16.384 Zustände speichern. Eine 10m-Zone kann mehr als 160.000
Zustände speichern.
Beispielkonfiguration:

```text
http {
    # Eine 10-MB-Zone namens 'per_ip' definieren, um Verbindungen nach IP zu verfolgen.
    # $binary_remote_addr ist speichereffizienter als $remote_addr.
    limit_conn_zone $binary_remote_addr zone=per_ip:10m;
    server {
        # Wendet ein allgemeines Limit von 20 Verbindungen pro IP-Adresse für diesen Server an.
        # Dies kann ein sinnvoller Ausgangspunkt für eine öffentliche Website sein.
        limit_conn per_ip 20;
        # Für einen ressourcenintensiven Download-Bereich kann ein strengeres Limit angewendet werden.
        location /downloads/ {
            limit_conn per_ip 5;
        }
    }
}
```

## 5.2.5 Sicherstellen, dass Rate-Limits pro IP-Adresse festgelegt sind (Manual)

Level: L2

Definieren Sie zunächst eine Shared-Memory-Zone im http-Block. Wenden Sie
anschließend ein sorgfältig abgestimmtes Limit nur auf die spezifischen location-
Blöcke an, die Schutz benötigen.
Die "Leaky Bucket"-Parameter verstehen:
rate: Die durchschnittliche Rate, mit der der Bucket "ausläuft" (Anfragen werden
verarbeitet). 5r/s bedeutet 5 Anfragen pro Sekunde.
burst: Die Größe des Buckets. Dies ist die Anzahl von "Token"-Anfragen, die
ein Client über die definierte Rate hinaus stellen kann. burst=10 erlaubt einem
Client, bis zu 10 Anfragen sofort abzusenden, bevor das Rate Limit greift.
nodelay: Ohne nodelay werden überschüssige Anfragen innerhalb eines
Bursts in eine Warteschlange gestellt und mit der definierten rate verarbeitet
(was den Client ausbremst). Mit nodelay werden überschüssige Anfragen sofort
verarbeitet, solange sie in den Burst-"Bucket" passen, und nur Anfragen, die das
Burst-Limit überschreiten, werden abgelehnt. Für APIs und Login-Seiten wird
nodelay im Allgemeinen für eine bessere User Experience bevorzugt.
Beispielkonfiguration:

```text
http {
    # Definiert eine 10MB-Zone für Login-Versuche.
    # Rate: durchschnittlich 1 Anfrage pro Sekunde.
    limit_req_zone    $binary_remote_addr zone=login_limit:10m rate=1r/s;
    server {
        # KEIN globales Rate-Limit hier!
        location / {
            # Normaler Traffic, kein Rate-Limit
        }
        # Ein striktes Rate-Limit NUR auf den Login-Endpunkt anwenden
        location /login {
            # Verwendet die Zone 'login_limit'.
            # Erlaubt einen Burst von 5 Anfragen, erzwingt danach das 1r/s-Limit.
            # 'nodelay' stellt sicher, dass ein Benutzer ein Formular schnell erneut senden kann, ohne künstlich ausgebremst zu werden.
            limit_req    zone=login_limit burst=5 nodelay;
            # ... andere Einstellungen ...
        }
    }
}
```

## 5.3.1 Sicherstellen, dass der X-Content-Type-Options-Header konfiguriert und aktiviert ist (Manual)

Level: L1

Öffnen Sie die NGINX-Konfigurationsdatei, die Ihre server-Blöcke enthält. Fügen Sie
die unten stehende Zeile in Ihren server-Block ein, um den X-Content-Type-
Options-Header hinzuzufügen und Ihren User-Agent anzuweisen, Inhaltstypen nicht
zu sniffen.

```text
add_header X-Content-Type-Options "nosniff" always;
```

## 5.3.2 Sicherstellen, dass die Content Security Policy (CSP) aktiviert und ordnungsgemäß konfiguriert ist (Manual)

Level: L2

CSP muss auf die jeweilige Anwendung zugeschnitten werden. Es gibt keine einzelne
"korrekte" Richtlinie.
Schritt 1: Baseline-Richtlinie (hohe Sicherheit)
Beginnen Sie mit einer Richtlinie, die standardmäßig alles verweigert und nur
Ressourcen vom gleichen Ursprung erlaubt. Sie verhindert außerdem, dass die Website
von beliebigen Seiten eingebettet wird (Clickjacking-Schutz).

```text
add_header Content-Security-Policy "default-src 'self'; frame-ancestors 'self'; form-action 'self';" always;
```

Schritt 2: Anpassung (Beispiel)
Wenn Ihre Anwendung Bilder von einem CDN lädt und von einer bestimmten Partner-
Website eingebettet werden können muss:

```text
add_header Content-Security-Policy "default-src 'self'; img-src 'self' https://cdn.example.com; frame-ancestors 'self' https://partner-site.com;" always;
```

Hinweis: Verwenden Sie während der Testphase Content-Security-Policy-
Report-Only, um Ihre Richtlinie zu debuggen, ohne die Website zu beeinträchtigen.

## 5.3.3 Sicherstellen, dass die Referrer-Policy aktiviert und ordnungsgemäß konfiguriert ist (Manual)

Level: L2

Fügen Sie die folgende Zeile zu Ihrem server- oder http-Block hinzu. Dieses Beispiel
verwendet die robuste Standardeinstellung, die den Datenschutz gewährleistet, ohne
interne Analysen zu beeinträchtigen.

```text
add_header Referrer-Policy "strict-origin-when-cross-origin" always;
```

Wenn maximale Privatsphäre erforderlich ist und selbst für interne Links keine
Referrer-Daten benötigt werden:

```text
add_header Referrer-Policy "no-referrer" always;
```
