#!/bin/sh
# Rebuild package-lock.json after the test package 1.0.0 is published.
# Reads the public registry only. Runs no install script.
# Locks the test package at exactly 1.0.0 and keeps package.json at ^1.0.0.
# Fails unless the lock holds 1.0.0 for the test package and axios is unchanged.
set -e
PKG=pagelog-test-package-harmless
LOCK=${LOCK:-package-lock.json}

axios_before=$(node -e 'const l=require("./'"$LOCK"'").packages["node_modules/axios"];console.log(l.version+" "+l.integrity)')

npm install "$PKG@1.0.0" --package-lock-only --ignore-scripts --no-audit --no-fund

# npm may rewrite the range; put it back.
node -e '
const fs=require("fs");const p=JSON.parse(fs.readFileSync("package.json"));
p.dependencies["'"$PKG"'"]="^1.0.0";fs.writeFileSync("package.json",JSON.stringify(p,null,2)+"\n")'

node "$(dirname "$0")/check-lock.js" "$LOCK" "$axios_before"
echo "Lock is correct. Next: update the README text about the lock in the same commit as the new lock."
