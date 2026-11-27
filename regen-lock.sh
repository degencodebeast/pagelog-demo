#!/bin/sh
# Rebuild package-lock.json after the test package 1.0.0 is published.
# Reads the public registry only. Runs no install script.
set -e
npm install --package-lock-only --ignore-scripts --no-audit --no-fund
grep -A1 '"node_modules/pagelog-test-package-harmless"' package-lock.json
grep -A1 '"node_modules/axios"' package-lock.json
