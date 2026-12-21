# Remediation steps - CIS MCP Server Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure MCP protocol version is pinned and logged (Automated)

Level: L1

Configure the deployment to reject any request that asserts a version outside the
allowlist, omits it, or carries disagreeing header and body values, and to record the
asserted version on every request. The version is asserted twice per Streamable HTTP
POST, in the MCP-Protocol-Version header and in _meta under
io.modelcontextprotocol/protocolVersion, and the two are required to
match. The MCP server, or an L7 gateway able to inspect the body, rejects these in
request-handling middleware: an out-of-allowlist version with -32022
(UnsupportedProtocolVersion), a header that disagrees with the body or a
missing MCP-Protocol-Version header with -32020 (HeaderMismatch), and a
request whose _meta omits the protocol version value with -32602 (Invalid
params). All are rejected at HTTP 400.
Record the asserted version, the request direction, and the client identity from _meta
on every request, and ship the logs to the SIEM. The Audit reads the version from that
_meta key, so a deployment that records it under a different name changes the Audit
and this field together.
Record the approved revision(s) in the enterprise MCP registry and export them to the
newline-delimited allowlist the Audit reads, one per line, with Unix line endings.
A gateway can reject unapproved or absent header values as a first filter, but it cannot
compare the header against _meta, so it does not replace the server-side validation.
The following nginx example defines the allowlist in the http context:

```text
map $http_mcp_protocol_version $mcp_ver_ok {
 default 0;
 "2026-07-28" 1;
}
```

Then apply the check inside the MCP location block:

```text
if ($mcp_ver_ok = 0) { return 400; }
```

The map alone only defines the variable. The if rejects the request. Both are required.

## 1.2 Ensure server capability baseline is established and documented (Manual)

Level: L1

Establish the baseline from a server in a known-good state, have it reviewed, and store
it in the enterprise registry under change control.
Run the following script to capture the baseline as the canonical JSON capability object.
Capturing from a drifted server writes the drift into the baseline, so capture only from a
server in its approved state. The script leaves any existing baseline untouched if the
configuration cannot be retrieved or the server advertises an empty set:

```text
MCP_URL="https://<SERVER_URL>/mcp" BASELINE="<BASELINE_DIR>/<SERVER>.capabilities.json"
mkdir -p "$(dirname "$BASELINE")"
LEAF='(paths(type | IN("string","number","boolean","null")), paths(type == "object" and length == 0), paths(type == "array" and length == 0)) as $p | $p | tojson' resp=$(curl -sS --connect-timeout 5 --max-time 20 -X POST "$MCP_URL" \
 -H 'Content-Type: application/json' \
 -H 'Accept: application/json, text/event-stream' \
 -H 'MCP-Protocol-Version: 2026-07-28' \
 -H 'Mcp-Method: server/discover' \
 -d '{"jsonrpc":"2.0","id":1,"method":"server/discover","params":{"_meta":{"io.modelcontextprotocol/protocolVersion":"2026-07-28","io.modelcontextprotocol/clientInfo":{"name":"cis-benchmark-audit","version":"1.0"},"io.modelcontextprotocol/clientCapabilities":{}}}}') json="$resp"
printf '%s' "$json" | jq -e . >/dev/null 2>&1 || json=$(printf '%s' "$resp" | sed -n 's/^data: //p' | head -n1)
if [ -z "$resp" ]; then
 echo "ERROR: no response from the MCP endpoint, baseline not written"
elif ! printf '%s' "$json" | jq -e . >/dev/null 2>&1; then
 echo "ERROR: response body is not JSON, baseline not written"
elif printf '%s' "$json" | jq -e 'has("error")' >/dev/null 2>&1; then
 echo "ERROR: server/discover rejected with code $(printf '%s' "$json" | jq -r '.error.code'), baseline not written"
elif ! printf '%s' "$json" | jq -e '.result.capabilities | type ==
"object"' >/dev/null 2>&1; then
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
```

The script refuses to write an empty baseline since a zero-entry baseline recorded
without review passes every later audit. If an empty set is genuinely approved, record it
by writing {} to the baseline path under change control. Otherwise, review the captured
file and commit it to the registry before treating it as approved. Re-capture any baseline
still in the earlier newline-delimited format, which the Audit otherwise reports as ERROR.
Disable any capability not in the baseline through the server's own configuration since a
proxy cannot enforce capability advertisement. Document intentional exceptions with
approver, justification, and date, and re-establish the baseline whenever a version,
configuration, or extension change alters the advertised configuration, down to a nested
setting value.
Under the 2026-07-28 revision, the Logging capability is deprecated with a minimum
twelve-month support window, so Logging continues to function during that window, but
do not approve it into a new baseline. Roots and Sampling are also deprecated, but are
client capabilities and do not appear in a server's advertised set.

## 1.3 Ensure newly advertised server capabilities are re-validated before invocation (Manual)

Level: L2

Implement a capability staging gate at the application or host layer, or at a centralized
gateway. A plain reverse proxy cannot host the gate since the decision depends on
protocol-level capability state.
Open and maintain the subscriptions/listen streams covering every notification
type in scope, and re-establish any stream that closes, because a server sends no type
the client has not requested. A capability set can also refresh when its freshness
expires, so run the diff on every refresh, not only on receipt of a notification.
On each refresh, diff the newly advertised set against the last approved set, place
additions in a pending state, deny their invocation, and record the event. Where the
gate is inside the server's own tool handling, the denial reaches the client as a
successful result carrying isError: true, so make the denial text name the pending
or unauthorized state.
Record each change in the audit log with the capabilities added as a non-empty list of
names, the approval state (pending, approved, or denied), the approver, and the
timestamp. The approver and timestamp may be null only while the state is pending.
Use the same field names the Audit reads. Tie the approved set back to the capability
baseline.

## 1.4 Ensure MCP client and server identity metadata is captured and validated against the asset inventory (Automated)

Level: L1

Configure the MCP server, the host, or an application-layer gateway able to read the
JSON body to record clientInfo from each request and serverInfo from each
response into the audit log, with a correlation ID on each entry. The identity travels in
the JSON body, not in an HTTP header, so a plain reverse proxy cannot capture it.
Configure the approved clients and servers to emit these fields. Both are optional, and
supported Tier 1 SDKs commonly send them unless configured otherwise, so confirm
nothing has disabled them.
Export the approved identities from the registry to two newline-delimited files at the
paths the Audit reads, one name|version pair per line, servers in one file and clients
in the other, using Unix line endings. Generate the export from the registry rather than
by hand, and enforce a registry naming policy that excludes the pipe character, carriage
returns, and line breaks so no identity can break the one-pair-per-line format.
Run the following script to create the export directory and confirm both exports are well
formed:

```text
REGDIR="<REGISTRY_DIR>"
REG="$REGDIR/approved_identities.txt"
CREG="$REGDIR/approved_client_identities.txt"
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
```

Configure the capturing layer to alert when an observed identity or version is absent
from the registry, or when an advertised capability set differs from the registered profile.
Treat an unreconciled alert as an open finding.
These fields are self-reported, and an adversary bypasses them by changing a string,
so do not block tool invocation on them. Where a deployment refuses an unrecognized
server, bind the refusal to the authenticated channel identity under the authorization
Recommendations or the pinned artifact hash under the supply-chain
Recommendations, using the captured identity as the correlation key.

## 2.1 Ensure stdio is preferred for local, single-user servers (Manual)

Level: L1

Reconfigure the server to use stdio and restart it. Then run the following command to
confirm the server process owns no TCP listener, substituting the service unit name.
The check reports ERROR and stops if the service did not restart, is not active, or has no
active MainPID:

```text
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
```

A PASS confirms no TCP listener is owned by the MCP server process. It does not by
itself prove the transport is stdio, which the manual assessment confirms from the
server configuration.

## 2.2 Ensure TLS is required for HTTP and plaintext is disallowed (Automated)

Level: L1

Terminate TLS in front of the MCP server and redirect or refuse plaintext. The following
nginx example defines the upstream, redirects port 80 to HTTPS, restricts protocols to
TLS 1.2 and 1.3, and proxies the MCP path. Substitute the upstream address, the
server name, and the certificate paths:

```text
upstream mcp_upstream {
    server <MCP_UPSTREAM_ADDR>;
}
server {
    listen 80;
    server_name <MCP_SERVER_NAME>;
    return 308 https://$host$request_uri;
}
server {
    listen 443 ssl;
    server_name <MCP_SERVER_NAME>;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_certificate <TLS_CERTIFICATE_PATH>;
    ssl_certificate_key <TLS_CERTIFICATE_KEY_PATH>;
    location /mcp { proxy_pass http://mcp_upstream; }
}
```

After applying the configuration, run the Audit to confirm all three probes print PASS.

## 2.3 Ensure authentication propagates through proxies to request- scoped SSE responses (Manual)

Level: L2

Configure each proxy hop to forward the Authorization header to the upstream for
both the initial stream and any reconnect, and to pass the SSE response through
without buffering so the stream is not held or broken. Because a reconnect is a new
POST, the same rule covers it, and there is no separate resumption path. The following
nginx example is illustrative. Other proxies use their own header-forwarding directives:

```text
proxy_set_header Authorization $http_authorization;
proxy_pass_request_headers on;
proxy_buffering off;
proxy_read_timeout 3600s;
```

Pin proxy and client or server versions known to handle streaming authentication
correctly, and re-run the Audit after any proxy upgrade.

## 2.4 Ensure required MCP request metadata headers are present and consistent with the request body (Automated)

Level: L1

Configure the MCP server to reject with HTTP 400 and the HeaderMismatch error (-
32020) any request that is missing the MCP-Protocol-Version or Mcp-Method
header, is missing the Mcp-Name header on tools/call, resources/read, or
prompts/get, or whose header values disagree with the body after Base64 sentinel-
encoded values are decoded. Because behavior varies by SDK version and adapter,
deploy a server build or SDK version that implements 2026-07-28 request metadata
validation and confirm the entry point enforces it with the Audit.
As a layered defense, the gateway can enforce header presence, which needs no body
inspection. This layer assumes recommendation 1.1 already enforces an approved
protocol version. Without that check, an intermediary acting on the mirrored Mcp-
Method or Mcp-Name headers can be fed unvalidated headers by a downgraded
request. The following nginx example is illustrative. The three map directives go in the
http context, the maps flag a missing Mcp-Method on any request and a missing Mcp-
Name on the three methods that require it, and the location line places the checks inside
the MCP location block ahead of proxy_pass:

```text
map $http_mcp_method $cis_mcp_method_missing {
    default 0;
    "" 1;
}
map $http_mcp_method $cis_mcp_name_required {
    default 0;
    "tools/call" 1;
    "resources/read" 1;
    "prompts/get" 1;
}
map "$cis_mcp_name_required:$http_mcp_name" $cis_mcp_name_missing {
    default 0;
    "1:" 1;
}
server {
    location /mcp { if ($cis_mcp_method_missing) { return 400; } if ($cis_mcp_name_missing) { return 400; } proxy_pass http://mcp_upstream; }
}
```

Apply with a configuration test and reload, for example nginx -t && systemctl
reload nginx. The gateway enforces presence only. It cannot compare header
values to the body, so it does not replace server-side consistency validation. When the
gateway layer is deployed, run the Audit against the origin endpoint directly, because
the gateway intercepts the missing-header probes with a plain 400 that the Audit
records as ERROR. Confirm all three commands print PASS against the origin.

## 2.5 Ensure Origin header is validated on all Streamable HTTP requests to prevent DNS rebinding attacks (Automated)

Level: L1

Configure the MCP server to validate the Origin header on every Streamable HTTP
request and return HTTP 403 for any present Origin not on an explicit allowlist, logging
the rejection as a security event. For locally bound servers, bind to localhost and reject
non-localhost Origins. As layered defense, the gateway can enforce the allowlist. The
following nginx example is illustrative:

```text
map $http_origin $cis_mcp_origin_ok {
    default 0;
    "https://app.example.com" 1;
}
server {
    location /mcp { if ($cis_mcp_origin_ok) { set $cis_block 0; } if ($http_origin) { set $cis_block "${cis_block}1"; } if ($cis_block = 1) { return 403; } proxy_pass http://mcp_upstream; }
}
```

The gateway enforces the allowlist for present Origins but does not replace server-side
validation, which the specification requires. Where a web UI is served alongside the
MCP endpoint, set an explicit Access-Control-Allow-Origin allowlist, do not
combine Access-Control-Allow-Credentials: true with a wildcard origin, and
set a restrictive Content-Security-Policy: frame-ancestors.

## 3.1.1 Ensure stdio server credentials are sourced from the environment or OS credential store (Automated)

Level: L1

Configure stdio servers to receive credentials from the environment or an OS secret
store, not through an interactive OAuth flow or a command-line argument. The following
example uses secret-tool from libsecret, so adapt it to your store. Place the export
in the unit's environment setup (an EnvironmentFile or wrapper script), not on the
command line, then exec the server. Run the following command to retrieve the
credential and export it before launch:

```text
export MCP_API_TOKEN="$(secret-tool lookup app mcp-server)"
```

Remove any interactive OAuth configuration and any credential passed as a command-
line argument. This does not affect a downstream OAuth client the server uses to reach
a third-party service. Restart the server and re-run the Audit.

## 3.1.2 Ensure OIDC/OAuth 2.1 or short-lived API tokens are used for remote servers (Manual)

Level: L1

Configure remote MCP servers to require OAuth 2.1/OIDC, or client_credentials
for machine-to-machine access. They issue short-lived audience-bound tokens and
validate iss on authorization responses. This spans the client, server, and authorization-
server layers with no single runnable command. Set a short access-token TTL (a
common baseline is \<= 1 hour) with refresh-token rotation, require PKCE for public
clients, and enforce audience and iss validation on the MCP server. Register clients
through Client ID Metadata Documents where supported. A client using Dynamic Client
Registration or pre-registration declares its OpenID Connect application_type and
binds registered credentials to the issuer, re-registering on resource migration. Record
these as authorization-server and server configuration in the enterprise registry. Verify
with the Audit.

## 3.2.1 Ensure per-tool authorization policies are enforced (Manual)

Level: L2

Configure the server or gateway to enforce deny-by-default per-tool authorization keyed
to role and identity, and to log every decision. This is application, server, or gateway
logic with no portable config or command. Define a deny-by-default policy that allowlists
tools per role, map identities to roles from the authenticated token, and reference the
enterprise tool risk classification rather than server-provided annotations (see
Recommendation 3.2.3). For every invocation, emit an authorization decision log entry
(allow and deny) with the tool name, calling identity, matched rule, timestamp, and a
correlation identifier. Verify with the Audit using least-privileged and authorized test
identities.

## 3.2.2 Ensure token passthrough to downstream APIs is forbidden (Manual)

Level: L1

This is server or gateway logic with no portable command. On an inbound request,
validate that the token's audience is this MCP server and reject it otherwise. To call a
downstream API, obtain a separate token whose audience is that downstream API,
using token exchange when acting on behalf of a user or client_credentials when
the server acts as itself, and never forward the inbound token. Pair with audience and
issuer alerting (see Recommendation 7.2.1) so passthrough or wrong-audience tokens
raise an alert in production.

## 3.2.3 Ensure server-provided tool annotations are not relied upon for authorization or HITL gating decisions (Manual)

Level: L1

Configure authorization and human-in-the-loop logic to key on the enterprise tool risk
classification, never on server-provided annotations. Remove any rule that branches on
readOnlyHint, destructiveHint, idempotentHint, or openWorldHint, and
replace it with a lookup of the tool name or identifier in the enterprise risk classification
registry. Document the risk tier for each approved tool in the capability baseline
independently of server metadata. Where a gateway or host performs the gating, apply
the classification there as the enforcement point of record. Verify with the Audit using a
tool classified destructive that advertises readOnlyHint: true, confirming it is still
gated.

## 3.3.1 Ensure OAuth tokens are audience-bound to the MCP server using Resource Indicators (Automated)

Level: L1

Bind token audience across the client, the authorization server, and the MCP server
since no single command configures all three. Configure the client to include the
resource parameter identifying this server in both the authorization and token
requests, and the authorization server to set the token aud accordingly. Configure the
MCP server to validate that aud equals this server on every request and to reject a
token bound to a different resource. Client-side iss validation is configured on the client
under Recommendation 3.1.2. Verify with the Audit.

## 3.3.2 Ensure OAuth discovery metadata is served over TLS and validated against the approved authorization server list (Automated)

Level: L2

Configure the MCP server, or the gateway terminating its OAuth surface, to serve
Protected Resource Metadata only over TLS, with authorization_servers
containing exactly the approved entries and resource set to the server's canonical
URI. Serve the same Protected Resource Metadata document on every discovery path
the server supports, whether the WWW-Authenticate challenge or the well-known
URIs. Generate the approved-authorization-server export from the identity governance
system under change control, one issuer per line with carriage returns stripped,
following the Section 1 export conventions. Restrict write access on the metadata
documents or their generating configuration to the deployment pipeline identity. Where
a gateway serves the metadata, apply the same restrictions there and treat gateway
serving as the enforcement point of record for this surface.

## 3.3.3 Ensure shared downstream service account identities are prohibited across multiple MCP tools or servers (Manual)

Level: L2

This is IAM and documentation work with no portable command. Maintain an identity
mapping inventory that records, for each server and tool, the downstream system it
reaches, the service principal or workload identity it uses, and the permissions granted.
Configure each MCP tool and server to use a dedicated downstream service identity,
and for each shared-identity case create a least-privilege dedicated identity and update
each configuration to use its own. Use workload identity federation and per-workload
IAM roles for cloud deployments, and separate OS user accounts or container identities
per stdio server. Prohibit sharing absent a documented, time-bound exception, and
record any case where separation is not yet feasible as an approved exception with
owner, justification, expiry, and compensating controls, reviewed at least annually.
Verify with the Audit.

## 3.3.4 Ensure OAuth scopes are minimized and elevated progressively (Manual)

Level: L2

Trim the scopes advertised in Protected Resource Metadata scopes_supported to
the minimal set the server's tools need, and do not advertise or grant broad wildcard
scopes such as admin:* unless a documented exception approves them. Configure
the authorization server so that a privileged operation returns an
insufficient_scope challenge naming all required scopes in a single challenge
rather than one at a time. Clients elevate through the step-up flow, requesting the union
of previously requested scopes and the challenge scopes so accumulated permissions
are preserved. Document the approved cumulative set, and the per-tool scopes that
compose it, in the capability baseline using the same scope names the Audit reads. For
servers with read and write tools, separate scope tiers (for example mcp:read,
mcp:write, mcp:admin). Verify with the Audit.

## 3.3.5 Ensure confused-deputy safeguards are applied for static OAuth client IDs (Manual)

Level: L2

This is application or server logic with no portable command. Maintain a per-user
registry of the MCP client client_id values that have been consented, check it before
any redirect to the third-party authorization server, and show an MCP-owned consent
page that names the client and the third-party scopes, with CSRF protection and anti-
framing. Validate redirect_uri by exact string match and reject any change without
re-registration. Generate a cryptographically random state per request, store it server-
side only after consent is approved, validate it at the callback, and make it single-use
and short-lived. Log consent per MCP client. Verify with the Audit.

## 4.1.1 Ensure per-tool consent or pre-approved allowlists are required (Manual)

Level: L1

Configure the host to require per-tool consent or a pre-approved allowlist before first
execution, and to present the full, unsummarized canonical tool definition (name,
description, input schema, output schema where present, title, and annotations) at the
point of decision. This behavior is set in host or client configuration, with no portable
command. Populate the pre-approved allowlist from the operator's assessment of which
tools are sensitive or high-impact and from the capability baseline, and configure the
host so that a newly advertised or modified tool from a
notifications/tools/list_changed notification is quarantined for re-validation
rather than auto-added. Record each consent and allowlist decision to the audit log with
the tool name, the decision (an explicit user approval, an explicit user denial, or an
approved allowlist match with a reference), the decision source, and confirmation that
the canonical tool definition was shown. Record tool executions with the tool name and
a timestamp, so the decision can be confirmed to precede first execution.

## 4.1.2 Ensure project-scoped MCP server definitions are not enabled or executed without explicit user approval (Manual)

Level: L1

These are client configuration settings, with no portable command. Disable the client's
project auto-trust or auto-approval of servers, so project-scoped definitions are
presented for approval rather than enabled automatically. Where the client supports it,
block auto-trust settings from being honored when they originate in project scope.
Require an explicit per-project approval before a project's server definitions are enabled
or any command from them runs. Keep the client updated to a version that gates
project-scoped definitions behind that approval.

## 4.1.3 Ensure Elicitation requests are consented, redacted, and identity-bound (Manual)

Level: L1

These are host and server configuration settings, with no portable command. Configure
the host to present server-initiated elicitation with clear server attribution and to require
an explicit user decision before form data is submitted or a URL is navigated to. Apply a
redaction filter that removes API keys, passwords, and common PII formats from any
surfaced context, and record that the redaction check ran. Rate-limit server-initiated
elicitation. In the server's elicitation handling, route any request for secrets through URL
mode and never form mode, and for URL-mode flows securely associate any stored
state with the individual user and verify that the same user completes the flow, deriving
identity from MCP authorization credentials where possible. Log every elicitation event
with the server identity, the mode, the user's decision and its source, the redaction
result, and the mode-specific fields (requestedSchema for form mode, the target
origin or URL for URL mode).

## 4.1.4 Ensure Sampling consent and redaction controls are implemented where Sampling is in use (Automated)

Level: L2

These are host and server configuration settings, with no portable command. Configure
the host to require an explicit user decision before forwarding a server-initiated sampling
request to the model. Apply a redaction filter that removes API keys, passwords, and
common PII formats from context before it is sent, and record that the redaction check
ran. Rate-limit server-initiated sampling. Log every sampling event with the server
identity, a request or correlation identifier, the request type, the user's decision and its
source, and the redaction result, without logging raw sensitive prompts. Because
sampling is deprecated under the 2026-07-28 revision, plan migration to direct LLM-
provider integration, and until that migration completes keep these controls in force
wherever sampling remains enabled.

## 4.1.5 Ensure a human can deny tool invocations and sensitive or high-impact operations require confirmation (Manual)

Level: L2

These are host and gateway configuration settings, with no portable command.
Configure human-in-the-loop controls at the host or the gateway, the enforcement point,
so a human can deny any tool invocation and sensitive or high-impact operations
require explicit confirmation or approval before execution, while routine reads proceed
without a prompt but are logged. Maintain the operator's classification of which
operations are sensitive or high-impact independently of server-provided annotations
(see Recommendation 3.2.3), and review it whenever a tool is added or its behavior
changes. Apply the confirmation to a multi-step sequence that is collectively high-
impact, not only to an individual call. Show the tool inputs to the user before the call so
the confirmation is informed.

## 4.2.1 Ensure filesystem scope is restricted to least privilege and enforced by OS-level controls (Manual)

Level: L1

Enforce containment with a control that denies by default. The strongest options are a
mandatory access control profile (AppArmor or SELinux) confining the process to its
working set, or running the server in a mount namespace or container where only the
work directory is bind-mounted in (read-only where writes are not needed) so paths
outside it are not visible at all. POSIX ACLs are a useful supplement but are a grant
mechanism, not a default-deny boundary. They constrain only the paths you name and
do not remove the account's standard-permission access to everything else. Where
ACLs are used as a supplement, restrict the work directory, set a default ACL so newly
created files inherit it, and apply targeted denies to known-sensitive directories. Run the
following commands to apply the supplementary ACLs:

```text
setfacl -R -m u:<MCP_SERVICE_ACCOUNT>:rX <WORK_DIR>
setfacl -R -d -m u:<MCP_SERVICE_ACCOUNT>:rX <WORK_DIR>
setfacl -R -m u:<MCP_SERVICE_ACCOUNT>:--- <SENSITIVE_DIR>
```

The MAC profile or bind-mount is the boundary, and the ACLs harden within it.

## 4.2.2 Ensure MCP stdio server subprocess environment is restricted to the minimum required variables (Automated)

Level: L1

Configure the host spawn logic to pass only the variables on each server's documented
allowlist to that stdio subprocess, rather than inheriting the parent environment. This is
host spawn-configuration, and the allowlist is a per-server artifact. Maintain the allowlist
with the minimum required variables for each server, one valid environment-variable
name per line and nothing else. The following creates the allowlist file the audit reads:

```text
cat > <ALLOWLIST_FILE> <<'EOF'
MCP_API_TOKEN
MCP_LOG_LEVEL
PATH
EOF
```

This command creates the allowlist artifact only and does not change the running
subprocess environment, so the Audit verdict flips from FAIL to PASS only after the host
spawn logic is configured to pass exactly the allowlisted variables, a step with no single
portable command. Review the allowlist whenever the server's capability baseline
changes, and document which secrets each server requires.

## 4.2.3 Ensure untrusted Resource URIs are not directly dereferenced outside MCP without scheme and destination policy (Manual)

Level: L1

Configure the host so that direct dereferencing of a Resource URI is governed by a
scheme and destination allowlist covering only what legitimate workflows require
(typically https only), and so that the host prompts for user confirmation on any
external navigation that is not pre-approved. This is client configuration, and there is no
portable command. Do not restrict the Resource URI identifier itself, which the host
reads through the server with resources/read. The allowlist must cover both
resource URIs returned directly by the server and URIs the model or client may
construct from tool outputs. Where direct navigation is proxied through a gateway, a
scheme filter can be added there as a coarse backstop that does not replace the client-
side allowlist. The following nginx example rejects non-HTTP(S) direct-navigation
requests, with the location path set to the site's actual direct-navigation route:

```text
map $arg_uri $uri_scheme_ok {
 default 0;
 "~*^https?(://|%3a%2f%2f)" 1;
}
location /resource-navigation/ {
 if ($uri_scheme_ok = 0) { return 400; }
}
```

For a gateway that percent-decodes the argument before matching, for example
through njs or a decode module, the literal "~*^https?://" test is sufficient, and the
encoded alternative is not needed. Choose whichever matches how the gateway reads
the argument.

## 4.3.1 Ensure MCP Apps content is rendered in sandboxed isolation with Content Security Policy enforced from declared metadata (Manual)

Level: L1

These are host configuration and host implementation settings, with no portable
command. Configure the host to render all MCP Apps content in sandboxed iframes,
building the Content Security Policy from the resource's declared csp metadata and
applying the extension's restrictive default when the declaration is absent. Do not add
external domains beyond the declaration, though the host may apply a stricter policy
than it. For web-based hosts, deploy the extension's sandbox proxy on a separate origin
and route all view communication through it. Enable logging of the effective CSP per
rendered resource. Restrict UI-delivering servers to the approved allowlist and include
UI resource content in content-hash verification.

## 4.3.2 Ensure MCP Apps permission requests default-deny, all app-to-host messages are logged, and high-risk channels are consented (Manual)

Level: L1

These are host configuration and host implementation settings, with no portable
command. Configure the host to deny all four MCP Apps permissions by default and to
grant one only on an explicit per-permission user decision recorded with a user decision
source, never automatically from the resource's request. Log every app-to-host
message with the requesting server identity, and gate the two high-risk channels,
ui/message and ui/update-model-context, behind an explicit user consent
decision recorded with a user decision source. Enforce the _meta.ui.visibility
declaration so that an app cannot call a tool whose visibility omits "app", and the
agent's tool list omits any tool whose visibility omits "model".

## 5.1.1 Ensure tool schemas and argument types are validated (Automated)

Level: L1

Add a validation middleware layer that runs before tool dispatch and validates every tool
call's arguments against the tool's input schema under the dialect the schema declares.
Return a schema-violating call as a tool execution error in a normal result with isError
set true, and reject a structurally malformed tools/call request as a protocol error.
Where a tool declares an outputSchema, validate the structured result against it
before returning. Sanitize all schema fields, meaning tool names, parameter names,
descriptions, and outputs, not only inputSchema, before they reach the model or
downstream use. Tighten schemas to strict types, disallow additionalProperties
where appropriate, and mark required fields. Configure the validator so it does not auto-
dereference external $ref URIs, and bound schema depth and validation time. This is
server middleware and configuration, and the exact validator is implementation-specific,
for example ajv for TypeScript servers, so there is no portable command.

## 5.1.2 Ensure resource templates with explicit URI patterns and MIME types are used (Automated)

Level: L1

Define a URI template and an explicit MIME type for every resource type in the server
configuration, and validate substituted template values against their expected pattern
before building the final URI. Configure the server to reject a read of a non-existent
resource with -32602 rather than returning an ambiguous empty result. Where the
deployment treats the approved template set as an access-control namespace, deny a
read outside that namespace and state the policy explicitly because the base protocol
does not require it. Where the deployment also serves resource bytes over HTTP
directly to a user agent, configure that HTTP surface, or the reverse proxy fronting it, to
set X-Content-Type-Options: nosniff on those responses. The following nginx
directive sets the header on a proxied resource surface:

```text
add_header X-Content-Type-Options "nosniff" always;
```

## 5.1.3 Ensure prompt templates declare and validate their arguments (Automated)

Level: L1

Declare an arguments entry for every parameter of each prompt in the server
configuration, naming the parameter with a non-empty name and, where the argument
is required, marking it with a boolean required value. Configure the server to validate
provided argument values and, as the CIS-chosen deterministic behavior, reject an
invalid prompt name or a missing required argument with -32602. Run prompt logic
only in response to an explicit prompts/get call, and disable any path that runs a
prompt as a side effect of discovery or another operation. Configure the audit log to
record the prompt name on every invocation, and its out-of-band version where the
deployment versions prompts. This is server configuration, and there is no portable
command.

## 5.2.1 Ensure listChanged notifications are rate-limited to prevent client flooding (Automated)

Level: L2

Configure a minimum interval between two successive list_changed notifications of
the same type on the subscriptions/listen stream, and batch or debounce rapid
change events of a type into consolidated notifications rather than one per change.
Configure the audit log to record notification emissions with a timestamp and the
notification method so anomalous per-type rates can be detected. This is server
configuration, and there is no portable command.

## 5.2.2 Ensure sessions are not used as authentication and, where present, are bound to user identity (Manual)

Level: L1

Establish authentication per request through the transport authorization framework,
never through a session identifier or a continuity handle, and do not rely on a protocol
session under the 2026-07-28 revision. For cross-call continuity, issue an explicit
handle from a tool. Generate the handle from a cryptographically secure random
source, bind it to the authenticated identity, store the binding server-side in a shared
store for multi-node deployments, re-validate it against the identity on every use, and
expire it after a server-defined duration. Reject any request that presents only a handle
without independent authentication. This is server middleware and configuration, and
there is no portable command.

## 5.2.3 Ensure legacy Streamable HTTP session and stream- resumption mechanisms are disabled (Automated)

Level: L1

For the 2026-07-28 revision, do not implement resumable streams or protocol-level
sessions. Reject a standalone GET and a DELETE on the MCP endpoint with 405,
ignore a Last-Event-ID header, and neither mint nor echo an Mcp-Session-Id
header. Where a deployment streams responses, scope each streamed response to its
originating authenticated request and maintain per-identity separation so events cannot
be retrieved across identities. Where a tool uses the multi round-trip pattern, bind the
requestState blob to the originating identity and authorize it on the follow-up call.
Where the SDK in use exposes no server-side switch for the legacy surface, enforce the
rejection at a front proxy or gateway, returning 405 to a standalone GET or DELETE on
the MCP endpoint and stripping Mcp-Session-Id and Last-Event-ID before the
origin. Gateway enforcement covers only paths that traverse the gateway, so restrict
direct network reach to the origin where this layer is the enforcement point. This is
server middleware and configuration, and there is no portable command.

## 5.3.1 Ensure logs are separated from the protocol stream in stdio mode (Automated)

Level: L1

Configure the server's logging so all output goes to stderr or a file and never to
stdout. The exact setting is framework-specific. In Python, initialize the logging
module against a stderr stream and avoid print, which writes to stdout. In
Node.js, use console.error rather than console.log for diagnostics, and confirm
any logging library defaults to stderr. Under the 2026-07-28 revision, prefer stderr
or OpenTelemetry over the deprecated Logging capability. Add a startup guard to the
launch wrapper that fails the launch if anything reaches stdout before protocol input
arrives, and that distinguishes a failed launch from a clean start rather than treating an
empty stdout as success. This is server configuration, and there is no single portable
command.

## 5.4.1 Ensure path traversal and arbitrary filesystem access are prevented (Automated)

Level: L1

Configure the server's path-handling middleware to canonicalize every supplied path,
resolving symlinks and ../ via realpath or realpathSync, before any access
check. Reject the read unless the resolved real path is the approved root or a
descendant of it, compared by path component rather than by string prefix, and log
rejected attempts as security events. Set the approved directories in server
configuration. For defense in depth, add kernel-enforced confinement that resolves
beneath the root without following symlinks, and apply the OS-level isolation
Recommendations in Section 9. This is server middleware, so there is no portable
command for the canonicalization logic itself.

## 5.5.1 Ensure authorization, scope, and expiry controls are enforced on MCP Tasks (Manual)

Level: L2

Configure the server to generate task handles from a cryptographically secure random
source, for example a version-4 UUID. Enforce per-identity ownership at both
tasks/get and result retrieval, and re-validate authorization at retrieval time. Set a
finite, non-null ttlMs with scheduled cleanup. The extension makes expiry optional, so
a finite retention period is a Level 2 requirement under this Recommendation. Negotiate
the Tasks extension through the extension capability, with the client declaring
io.modelcontextprotocol/tasks in its per-request capabilities. The extension
defines no tasks/list method, so do not rely on task enumeration. This is server
middleware, and there is no portable command.

## 5.6.1 Ensure idempotency keys are required for side-effecting tool calls and duplicate side effects are prevented (Manual)

Level: L2

Add server middleware that requires an Idempotency-Key header for side-effecting
tools, classified per the tool risk tiers of Recommendation 4.1.5. Key the deduplication
store on the authenticated principal, the target server or resource, the tool name, the
idempotency key, and a canonical fingerprint of the request arguments, with a time-to-
live of at least 24 hours. Return the stored result when the same key arrives with the
same fingerprint. Reject a reuse of the same key with a different fingerprint as an
idempotency conflict, rather than returning the stored result or executing. For multi-node
deployments store keys in a shared distributed cache such as Redis so duplicates are
caught regardless of which instance serves the retry. This is server middleware and
configuration, and there is no portable command.

## 6.1 Ensure model context is minimized and MIME handling is honored (Manual)

Level: L1

Configure the server middleware to filter context to the minimum needed for the
operation, and to scrub secrets and personally identifiable information before
forwarding. Keep unvalidated bytes out of text context, and pass intentional image or
audio content as the provider's typed representation. Enforce a maximum context
payload size, coordinated with the deployment's request and response body-size limits.
Because sampling is deprecated as of the 2026-07-28 revision, apply the same
minimization and scrubbing to any context sent to a model provider through a direct
integration. This is server middleware and configuration, so there is no portable
command.

## 6.2 Ensure tokens and keys are protected in clients and servers (Automated)

Level: L1

Migrate all inline or embedded secrets to a managed secret store or system keychain,
and update deployment configuration to reference them from the store at runtime rather
than inline. This is a deployment and configuration change, and the exact store is
environment-specific. Implement automated rotation with alerts for credentials
approaching expiry. Rotate any secret that was previously embedded in deployed
configuration or an artifact since it must be treated as compromised.

## 6.3 Ensure outbound proxy and DNS controls are applied for resource fetchers (Manual)

Level: L1

Configure the MCP server's network environment so all outbound access routes through
the egress proxy and direct egress is blocked at the network or host-firewall layer,
restrict DNS resolution to approved internal resolvers, and define an FQDN allowlist of
permitted outbound destinations enforced at the proxy. These are network and host
configuration changes, and the exact mechanism (proxy environment, firewall egress
rules, resolver configuration) is environment-specific. The audit attributes a blocked
direct attempt only when the proxy path succeeds, so the deployment must have both a
working approved proxy path to a known test destination and a blocked direct path for
the audit to be conclusive. On a systemd-resolved host, set the approved upstream
resolvers in the resolver configuration rather than in /etc/resolv.conf, which
carries only the local stub. Log all outbound attempts, including blocked ones, as
security events.

## 7.1.1 Ensure lifecycle and invocation metadata is recorded (Automated)

Level: L1

Standardize the audit-log schema across all MCP components so every entry carries a
timestamp, a correlation identifier, an event type, the server identity, and the event-
specific metadata, and extend it to cover elicitation, approval and denial, and Task
lifecycle events. Use the JSON-RPC request id or a deployment correlation identifier for
the correlation field, and where distributed tracing is available propagate the W3C
traceparent in _meta and record the trace and span identifiers alongside it. Capture
logs at the server through stderr or an OpenTelemetry exporter rather than the
deprecated MCP logging utility, and ship them to a centralized store with integrity
controls such as write-once storage or signed log batches. The exact mechanism is
platform-specific, so this Recommendation states the required schema and pipeline
rather than a portable command.

## 7.1.2 Ensure non-null JSON-RPC request IDs are enforced and included in audit logs (Automated)

Level: L1

Configure the server to reject a request whose id is null, or whose id matches one still
awaiting a response, returning a JSON-RPC Invalid Request with error code -32600
and HTTP 400. For that check, track only the ids of requests still awaiting a response,
and release an id for reuse once its response has been sent, rather than retaining every
id seen. Record the JSON-RPC request id on every audit-log entry. Id-rule enforcement
is typically provided by a conformant SDK, so the remediation is usually a matter of not
overriding it and adding the request id to the log schema.

## 7.1.3 Ensure MCP audit records carry accurate, monotonic timestamps (Automated)

Level: L1

Configure the MCP audit pipeline to stamp every record with a timestamp in a
consistent parseable format drawn from a synchronized system clock, using the field
name declared in the audit-log schema, and ensure the recording host maintains a
synchronized clock so recorded timestamps track real time. Enabling time
synchronization on a systemd host is:

```text
sudo timedatectl set-ntp true
```

After enabling, set the trusted source and fallback in the time client's configuration and
wire the drift alert into the monitoring platform. Those steps are environment-specific
and have no single portable command.

## 7.2.1 Ensure alerts are generated on audience and issuer validation failures (Automated)

Level: L1

Configure the resource-server audience validation and the client issuer validation to
emit a structured audit event on every failure, each carrying a recognized event
identifier and an error code rather than a free-text log line. Add a SIEM rule that alerts
on those event identifiers and routes to the security operations team. As optional
defense in depth, a deployment may wire authorization-server introspection and
revocation checks into the validation path so revoked tokens also surface, but that is not
required to satisfy this Recommendation. The exact event schema and SIEM rule
syntax are platform-specific.

## 7.2.2 Ensure notifications/cancelled and notifications/progress messages are monitored for behavioral anomalies (Automated)

Level: L2

Configure structured logging to record issued requests with their JSON-RPC id and,
where progress is requested, their progressToken, and to capture cancellation and
progress notifications with server identity. On stdio, capture
notifications/cancelled and correlate it by params.requestId. On
Streamable HTTP, capture response-stream close and abort events, which are the
cancellation signal there, and correlate each to its originating request. Capture
notifications/progress and correlate it by params.progressToken. Where the
Tasks extension is in use, capture task lifecycle separately by taskId. Establish per-
server baselines over a learning period. Then add SIEM rules that alert on three
conditions: a per-server cancellation or stream-close rate above a baseline-derived
threshold, progress frequency or payload volume outside baseline, and any cancellation
requestId or progress progressToken that references no originating request.
Exclude requests re-issued after a broken stream from the anomaly logic. Route alerts
to the security operations team. The exact rule syntax is platform-specific.

## 8.1 Ensure third-party MCP servers and connectors are vetted and allowlists are enforced (Manual)

Level: L1

Establish a vetting workflow of code review and security assessment that completes
before a third-party server is added to the allowlist. Configure the host or client to refuse
connections to any server not on the allowlist. Key each allowlist entry on the server's
server.json name together with the approved locator, version, and content digest,
and key a remote server on its exact approved origin as well. Make sure the
enforcement point covers every distribution channel the deployment installs from, not
only the common package managers. Document each approved server's tool, resource,
prompt, and permission surface, and block any expansion or material change pending
review. Quarantine or remove any server in use that lacks a completed vetting record.
This is host, client, and process configuration, and the exact allowlist mechanism is
implementation-specific, so no single portable enforcement command is given.

## 8.2 Ensure third-party MCP servers are pinned to a verified content hash and re-vetted before updates (Manual)

Level: L1

Record the SHA-256 hash of each approved third-party server artifact, including its
dependency bundle, in the capability baseline, keyed to the server's server.json
name. Take the value from a native SHA-256 pin where one exists (mcpb
fileSha256, or an oci reference that uses a sha256: digest). Otherwise compute a
SHA-256 over the approved artifact by a documented procedure. Package-registry
integrity, such as an npm, pypi, or nuget feeds, is a separate install-time check and is
not the recorded value, and only the channels the deployment installs from need to be
covered. Configure the host or gateway to refuse to start any server whose recomputed
artifact hash does not match the value recorded for its identity, and to refuse any
installed server with no recorded approved hash. Implement a re-vetting workflow,
equivalent to initial onboarding, triggered by a hash mismatch or an update notification.
This is host, gateway, and process configuration, and the blocking enforcement is
implementation-specific.

## 8.3 Ensure third-party MCP server artifacts are served exclusively from an internal private mirror (Manual)

Level: L2

Establish an internal artifact mirror (for example a self-hosted registry such as
Artifactory or Nexus, an internal container registry, and an internal MCP registry)
holding only vetted, hash-verified artifacts, and configure production host package
managers and container runtimes to use only those internal sources. Run the following
command to point npm and pip at the internal mirror:

```text
npm config set registry https://<INTERNAL_REGISTRY>
pip config set global.index-url https://<INTERNAL_PYPI>
```

Remove or repoint any npm scoped registry (@scope:registry=) and any pip
extra-index-url or find-links entry that resolves to a source other than the
internal mirror, including their environment overrides (PIP_EXTRA_INDEX_URL,
PIP_FIND_LINKS), so that no configured source bypasses the mirror. Configure the
container runtime and any mcpb install path to pull only from the internal registry.
Configure network egress controls on production hosts to block direct access to the
public sources for every channel in use, scoped to those registry endpoints rather than
a blanket deny.

## 9.1 Ensure remote MCP servers run in containers or VMs with least privilege and gateway ingress controls applied (Manual)

Level: L2

Configure the container for a non-root user, a read-only root filesystem, all capabilities
dropped with only strictly required capabilities added back, and no-new-privileges.
Leave Docker's default seccomp and AppArmor profiles in place rather than disabling
them. Under Docker, run the server with the following hardened configuration, omitting
--cap-add when no capability is approved:

```text
docker run --user <UID>:<GID> --read-only --cap-drop=ALL --cap-add=<APPROVED_CAP> --security-opt no-new-privileges <IMAGE>
```

Do not use --privileged, --security-opt seccomp=unconfined, or --
security-opt apparmor=unconfined. Managed container platforms and
Kubernetes set the same properties through the container security context. Apply the
following, omitting add when no capability is approved, and attach an AppArmor or
SELinux profile through the platform's mechanism:

```text
securityContext:
  runAsNonRoot: true
  runAsUser: <UID>
  readOnlyRootFilesystem: true
  allowPrivilegeEscalation: false
  capabilities:
    drop: ["ALL"]
    add: ["<APPROVED_CAP>"]
  seccompProfile:
    type: RuntimeDefault
```

For a server deployed in a VM or directly on a host rather than a container, configure
the equivalent properties on the service manager. Run it under a dedicated non-root
account and apply the following directives to the systemd unit, leaving
CapabilityBoundingSet empty when no capability is approved and replacing
AppArmorProfile with SELinuxContext on an SELinux host. Leave the mandatory
access control profile enabled:

```text
[Service]
User=<SERVICE_ACCOUNT>
NoNewPrivileges=yes
CapabilityBoundingSet=<APPROVED_CAPS>
ProtectSystem=strict
ReadWritePaths=<REQUIRED_PATHS>
SystemCallFilter=@system-service
AppArmorProfile=<PROFILE>
```

Separately, place the server behind a gateway that enforces ingress policy and
centralizes authorization, rate limiting, anomaly detection, and a kill switch. Enforce
outbound confinement separately at the host or network layer, for example with an
egress proxy or a network policy, because the ingress gateway does not mediate the
server's outbound connections. The gateway is distinct from the hardening and does not
substitute for it.

## 9.2 Ensure the MCP server process is confined to its working set by OS-level kernel-enforced controls (Automated)

Level: L1

Confine the MCP service account to its working directory with OS-level enforcement
and deny it access to sensitive paths. Then confirm the effective access with the
sentinel check in the Audit. Where POSIX ACLs are the chosen mechanism, the
following commands apply a working-directory-only restriction. They need setfacl from
the acl package and a filesystem mounted with ACL support:

```text
SVC_ACCT="<MCP_SERVICE_ACCOUNT>"
WORK_DIR="<MCP_WORK_DIR>"
SENSITIVE_DIR="<SENSITIVE_DIR>"
sudo setfacl -R -m u:"$SVC_ACCT":rX "$WORK_DIR"
sudo setfacl -R -m u:"$SVC_ACCT":--- "$SENSITIVE_DIR"
```

Where a mandatory access control profile is the chosen mechanism, author an
AppArmor or SELinux profile that confines the process to the same scope. The profile is
platform-specific and is not applied by the commands above. For containerized
deployments, expose only the working directory through a bind mount, read-only where
possible. Configure denied-access logging for anomaly detection.

## 9.3 Ensure local stdio MCP servers run under least-privilege identities with sandbox or container isolation (Manual)

Level: L2

Author an isolation profile for each approved local server that documents its required
paths, required network destinations, and required helper binaries. Run the server
inside a boundary that enforces that profile. The boundary may be a container with a
non-root user, a read-only root filesystem, dropped capabilities, and an egress policy. It
may be systemd sandboxing directives: a dedicated user, filesystem protection, a
default-deny egress policy set with IPAddressDeny=any and an IPAddressAllow
allowlist of the declared destinations, an approved capability set, and restricted system
calls. Or it may be a MAC profile with equivalent constraints. Set the execution identity
to a dedicated least-privilege account where the host supports launching servers under
one. Log denials from the boundary for anomaly detection. The mechanism differs by
platform, but the required properties (identity, filesystem, egress, subprocess) do not.

## 10.1 Ensure safe, static resources are cached with freshness limits and per-user data is never shared-cached (Manual)

Level: L1

Enable ETag or Last-Modified generation for genuinely static content, and set
Cache-Control max-age values appropriate to how static each resource is, with
invalidation on update. Mark all dynamic, identity-sensitive, and authorization-related
responses Cache-Control: no-store. This is web-server and application
configuration. Where a reverse proxy serves static content, the following nginx fragment
is illustrative. It sets a validator and max-age on the static location and no-store on
the dynamic location:

```text
location /static/ { etag on; add_header Cache-Control "public, max-age=3600"; } location /api/ { add_header Cache-Control "no-store" always; }
```

At the protocol layer, set cacheScope: private on resources/list,
resources/read, and other cacheable results for any per-user or identity-sensitive
data. Reserve cacheScope: public for genuinely non-identity-specific data. Set
ttlMs to a freshness bound appropriate to the data. Enforce per-primitive access
control independently of the cache scope.

## 10.2 Ensure request and response body size limits, token budgets, and per-principal quotas are enforced (Manual)

Level: L1

Configure a maximum request-body size at the reverse proxy and, independently, in
MCP application middleware. Set a maximum size for non-streaming response
payloads and a per-message size bound for streamed responses. Configure per-
request and per-workload caps on the token budget for model-proxying calls. Set per-
principal and per-tenant rate quotas distinct from global limits. These are server,
middleware, and proxy settings. At the proxy, the following nginx directive caps the
request body as one layer of the defense in depth. Set the value to the deployment's
chosen limit:

```text
client_max_body_size 1m;
```

Set the application-layer limits (request and response bytes, token budgets, per-
principal quotas) in the server configuration to match, so that a proxy misconfiguration
does not remove the only enforcement point.
