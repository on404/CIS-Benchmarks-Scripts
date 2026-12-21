# Notice

## Source

The benchmark content in this repository (recommendation titles, descriptions, rationale, audit and remediation text, and the spreadsheets, JSON files, remediation files and scripts made from it) comes from the CIS Benchmarks by the Center for Internet Security, Inc. (CIS): https://www.cisecurity.org/cis-benchmarks

CIS publishes the PDF versions of the CIS Benchmarks under the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International Public License (CC BY-NC-SA 4.0). This repository is an adaptation of that material and is shared under the same license. The full legal text is in [LICENSE](LICENSE) and at https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode

In short:

- **Attribution**: credit the Center for Internet Security as the source, link to the license, and say what you changed.
- **NonCommercial**: do not use this material for commercial purposes.
- **ShareAlike**: share any changed version under the same license.

The legal text in LICENSE is the one that applies. CIS's own terms of use, published on https://www.cisecurity.org, also apply.

## Changes from the original

This repository is not the original CIS Benchmarks. It was changed as follows:

- The content was extracted from the CIS PDFs automatically and saved as spreadsheets (`.xlsx`), JSON files and Markdown remediation files.
- PowerShell and shell scripts were generated from the remediation text. Their commands were tidied, and some were marked "review" or left out.
- The JSON files have an added `Levels` field and `schema_version`, and the scripts have added audit, backup and undo code.

It is not made, reviewed or endorsed by CIS. CIS, CIS Benchmarks and CIS Controls are trademarks of the Center for Internet Security, Inc.

## Tools

The files in `tools/` are original code, not CIS content, and are under the MIT license in [tools/LICENSE](tools/LICENSE).

## No warranty

The material is provided as is, without any warranty. Hardening a system can lock you out or break software: test every script on a virtual machine first.
