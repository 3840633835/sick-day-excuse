#!/bin/sh
# Determinism check: running main.py twice into two fresh output dirs
# must produce byte-identical entry.txt files.
set -e
cd "$(dirname "$0")"
rm -rf /tmp/sde-det-a /tmp/sde-det-b
mkdir -p /tmp/sde-det-a /tmp/sde-det-b
MAKEFUN_OUTPUT_DIR=/tmp/sde-det-a python3 main.py
MAKEFUN_OUTPUT_DIR=/tmp/sde-det-b python3 main.py
cmp /tmp/sde-det-a/entry.txt /tmp/sde-det-b/entry.txt
cmp /tmp/sde-det-a/entry.txt entry.txt
echo "determinism PASS"
