# Contributing

Fixes are welcome, especially for text or commands that the automatic extraction got wrong.

## Report a problem

- **Wrong text or command**: open a [wrong recommendation](https://github.com/on404/CIS-Benchmarks-Scripts/issues/new?template=wrong-recommendation.yml) issue.
- **A script fails**: open a [script failed](https://github.com/on404/CIS-Benchmarks-Scripts/issues/new?template=script-failed.yml) issue, with the log the script wrote.
- **A script could harm a system**: report it privately, see [SECURITY.md](SECURITY.md).

## Make a change

1. Fork the repo and create a branch.
2. Make the change. Keep the folder layout: one folder for each benchmark and version, with one `.json`, one `.xlsx`, a `README.md` and a `remediation.md`.
   Name the files `CIS_<Product>_Benchmark_v<version>.json` and `.xlsx`. When you add a newer version, rename the older folder to end in `-archive` and its files to end in `_ARCHIVE`.
3. Run the checks:

   ```bash
   python3 tools/check_repo.py                  # folders, names, BENCHMARKS.md, JSON and script settings
   pip install -r tools/requirements.txt        # jsonschema, for the next line
   python3 tools/cis_json.py validate           # JSON against schema/benchmark.schema.json
   pwsh -File tools/check_powershell.ps1        # if you changed a .ps1 (needs PowerShell 7)
   bash tools/test_linux.sh "Operating Systems/CIS-Ubuntu-Linux-24.04-LTS-v*"   # on that system or a VM
   ```

4. Open a pull request. The same checks run on it automatically.

## Rules for scripts

- A setting is **ready** only if it is safe to run on any computer the benchmark is for, needs no value from the user, and cannot lock anyone out. Otherwise mark it **review** and give the reason.
- Settings must be safe to run twice. To add a line to a file, use `cis_add_lines FILE "line"`, which adds it only once.
- A ready setting must make the change itself. One that only restarts a service or reloads its files is **review**.
- Do not edit the shared code of one script only: `check_repo.py` fails when it is not the same in every script.
- Use plain ASCII quotes and dashes in commands, not the curly ones from the PDF.
- Settings run as root without a terminal, so package commands need `-y` (`apt install -y`, `dnf remove -y`), or they stop at the prompt.
- A ready setting must not edit `/etc/ca-certificates.conf`, run `chmod -R` from `find`, or join letters to `sed -i` (write `sed -i -E`, not `sed -iE`). `check_repo.py` fails on these.
- Test a changed script on a virtual machine: `--check`, `--apply`, `--check` again, then `--undo`.
- If you change a recommendation, change it in the JSON, the spreadsheet and the scripts, so they stay the same.

## License

By contributing, you agree that your changes to benchmark content, data and scripts are shared under [CC BY-NC-SA 4.0](LICENSE), and changes to `tools/` under the [MIT license](tools/LICENSE).
