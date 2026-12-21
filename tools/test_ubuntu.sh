#!/usr/bin/env bash
# Run on Ubuntu 24.04 (the GitHub runner): list, --check, apply one setting twice, check it, undo it.
exec bash "$(dirname "$0")/test_linux.sh" "Operating Systems/CIS-Ubuntu-Linux-24.04-LTS-v*"
