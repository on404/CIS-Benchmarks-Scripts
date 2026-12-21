# Security policy

This repository holds hardening scripts. A wrong script can lock people out of their computers, weaken a setting instead of tightening it, or delete data, so these reports are taken seriously.

## Report privately

Use **[Report a vulnerability](https://github.com/on404/CIS-Benchmarks-Scripts/security/advisories/new)** (the Security tab) for:

- a script that does something harmful or different from what its recommendation says
- a "ready" setting that can lock users out or break a system without warning
- a problem in the backup, `--undo` or `-Undo` code that could lose or expose data
- anything in the repo that exposes secrets

Please include the benchmark folder, the script name, the recommendation number, the system you ran it on, and what happened. Do not open a public issue for these until a fix is out.

## Report publicly

Open a normal [issue](https://github.com/on404/CIS-Benchmarks-Scripts/issues/new/choose) for wrong or missing text, a script that fails without doing harm, or a check that gives the wrong result.

## What to expect

Reports are read on a best-effort basis; this is a volunteer project. A harmful setting is first moved to "review" so `--apply` no longer runs it, then fixed.

## Scope

The benchmark recommendations themselves come from CIS. If you think a recommendation is wrong in the original PDF, report it to CIS through [CIS WorkBench](https://workbench.cisecurity.org/).
