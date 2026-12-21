# CIS MCP Server Benchmark v1.0.1

Working files for the CIS MCP Server Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_MCP_Server_Benchmark_v1.0.1.xlsx` | All 55 recommendations with their audit and remediation details |
| `CIS_MCP_Server_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_mcp_server_v1.sh` | Shell script: 0 ready to run, 5 to review first |
| `l2_mcp_server_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 39 |
| L2 | 16 |

## Requirements

- Run it on the computer where MCP Server is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_mcp_server_v1.sh --show                 # list the settings and their commands
sudo ./l1_mcp_server_v1.sh --apply           # run the ready settings
sudo ./l1_mcp_server_v1.sh --apply --only ID # run one setting, also a review one
./l1_mcp_server_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_mcp_server_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (6)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | Ensure server capability baseline is established and documented (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows |
| 1.4 | Ensure MCP client and server identity metadata is captured and validated against the asset inventory (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1 | Ensure stdio is preferred for local, single-user servers (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 4.2.1 | Ensure filesystem scope is restricted to least privilege and enforced by OS-level controls (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.1 | Ensure remote MCP servers run in containers or VMs with least privilege and gateway ingress controls applied (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.2 | Ensure the MCP server process is confined to its working set by OS-level kernel-enforced controls (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |

## Not in the scripts (49)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure MCP protocol version is pinned and logged (Manual) | the benchmark gives no command |
| 1.3 | Ensure newly advertised server capabilities are re-validated before invocation (Manual) | the benchmark gives no command |
| 2.2 | Ensure TLS is required for HTTP and plaintext is disallowed (Automated) | the benchmark gives no command |
| 2.3 | Ensure authentication propagates through proxies to request- scoped SSE responses (Manual) | the benchmark gives no command |
| 2.4 | Ensure required MCP request metadata headers are present and consistent with the request body (Manual) | the benchmark gives no command |
| 2.5 | Ensure Origin header is validated on all Streamable HTTP requests to prevent DNS rebinding attacks (Automated) | the benchmark gives no command |
| 3.1.1 | Ensure stdio server credentials are sourced from the environment or OS credential store (Automated) | the benchmark gives no command |
| 3.1.2 | Ensure OIDC/OAuth 2.1 or short-lived API tokens are used for remote servers (Manual) | the benchmark gives no command |
| 3.2.1 | Ensure per-tool authorization policies are enforced (Manual) | the benchmark gives no command |
| 3.2.2 | Ensure token passthrough to downstream APIs is forbidden (Manual) | the benchmark gives no command |
| 3.2.3 | Ensure server-provided tool annotations are not relied upon for authorization or HITL gating decisions (Manual) | the benchmark gives no command |
| 3.3.1 | Ensure OAuth tokens are audience-bound to the MCP server using Resource Indicators (Manual) | the benchmark gives no command |
| 3.3.2 | Ensure OAuth discovery metadata is served over TLS and validated against the approved authorization server list (Manual) | the benchmark gives no command |
| 3.3.3 | Ensure shared downstream service account identities are prohibited across multiple MCP tools or servers (Manual) | the benchmark gives no command |
| 3.3.4 | Ensure OAuth scopes are minimized and elevated progressively (Manual) | the benchmark gives no command |
| 3.3.5 | Ensure confused-deputy safeguards are applied for static OAuth client IDs (Manual) | the benchmark gives no command |
| 4.1.1 | Ensure per-tool consent or pre-approved allowlists are required (Manual) | the benchmark gives no command |
| 4.1.2 | Ensure project-scoped MCP server definitions are not enabled or executed without explicit user approval (Manual) | the benchmark gives no command |
| 4.1.3 | Ensure Elicitation requests are consented, redacted, and identity-bound (Manual) | the benchmark gives no command |
| 4.1.4 | Ensure Sampling consent and redaction controls are implemented where Sampling is in use (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure a human can deny tool invocations and sensitive or high-impact operations require confirmation (Manual) | the benchmark gives no command |
| 4.2.2 | Ensure MCP stdio server subprocess environment is restricted to the minimum required variables (Manual) | the benchmark gives no command |
| 4.2.3 | Ensure untrusted Resource URIs are not directly dereferenced outside MCP without scheme and destination policy (Manual) | the benchmark gives no command |
| 4.3.1 | Ensure MCP Apps content is rendered in sandboxed isolation with Content Security Policy enforced from declared metadata (Manual) | the benchmark gives no command |
| 4.3.2 | Ensure MCP Apps permission requests default-deny, all app-to-host messages are logged, and high-risk channels are consented (Manual) | the benchmark gives no command |
| 5.1.1 | Ensure tool schemas and argument types are validated (Manual) | the benchmark gives no command |
| 5.1.2 | Ensure resource templates with explicit URI patterns and MIME types are used (Manual) | the benchmark gives no command |
| 5.1.3 | Ensure prompt templates declare and validate their arguments (Manual) | the benchmark gives no command |
| 5.2.1 | Ensure listChanged notifications are rate-limited to prevent client flooding (Automated) | the benchmark gives no command |
| 5.2.2 | Ensure sessions are not used as authentication and, where present, are bound to user identity (Manual) | the benchmark gives no command |
| 5.2.3 | Ensure legacy Streamable HTTP session and stream- resumption mechanisms are disabled (Automated) | the benchmark gives no command |
| 5.3.1 | Ensure logs are separated from the protocol stream in stdio mode (Manual) | the benchmark gives no command |
| 5.4.1 | Ensure path traversal and arbitrary filesystem access are prevented (Manual) | the benchmark gives no command |
| 5.5.1 | Ensure authorization, scope, and expiry controls are enforced on MCP Tasks (Manual) | the benchmark gives no command |
| 5.6.1 | Ensure idempotency keys are required for side-effecting tool calls and duplicate side effects are prevented (Manual) | the benchmark gives no command |
| 6.1 | Ensure model context is minimized and MIME handling is honored (Manual) | the benchmark gives no command |
| 6.2 | Ensure tokens and keys are protected in clients and servers (Automated) | the benchmark gives no command |
| 6.3 | Ensure outbound proxy and DNS controls are applied for resource fetchers (Manual) | the benchmark gives no command |
| 7.1.1 | Ensure lifecycle and invocation metadata is recorded (Automated) | the benchmark gives no command |
| 7.1.2 | Ensure non-null JSON-RPC request IDs are enforced and included in audit logs (Automated) | the benchmark gives no command |
| 7.1.3 | Ensure MCP audit records carry accurate, monotonic timestamps (Automated) | the benchmark gives no command |
| 7.2.1 | Ensure alerts are generated on audience and issuer validation failures (Automated) | the benchmark gives no command |
| 7.2.2 | Ensure notifications/cancelled and notifications/progress messages are monitored for behavioral anomalies (Automated) | the benchmark gives no command |
| 8.1 | Ensure third-party MCP servers and connectors are vetted and allowlists are enforced (Manual) | the benchmark gives no command |
| 8.2 | Ensure third-party MCP servers are pinned to a verified content hash and re-vetted before updates (Manual) | the benchmark gives no command |
| 8.3 | Ensure third-party MCP server artifacts are served exclusively from an internal private mirror (Manual) | the benchmark gives no command |
| 9.3 | Ensure local stdio MCP servers run under least-privilege identities with sandbox or container isolation (Manual) | the benchmark gives no command |
| 10.1 | Ensure safe, static resources are cached with freshness limits and per-user data is never shared-cached (Automated) | the benchmark gives no command |
| 10.2 | Ensure request and response body size limits, token budgets, and per-principal quotas are enforced (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
