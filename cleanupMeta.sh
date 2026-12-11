#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <app>" >&2
  exit 1
fi

cd "$(dirname "$0")"

cp .mtxrc.json .mtxrc.json.bak
trap 'mv .mtxrc.json.bak .mtxrc.json' EXIT
APP="$1" node -e '
  const fs = require("node:fs");
  const content = fs.readFileSync(".mtxrc.json", "utf8");
  fs.writeFileSync(".mtxrc.json", content.replaceAll("<app>", process.env.APP));
'

rm -f .mtxcache.json
svml_output="$(mtx svml)"

tenants="$(printf '%s\n' "$svml_output" \
  | awk '$1 ~ /^[0-9]+$/ && match($2, /^TENANT-.+-META$/) { print substr($2, 8, length($2) - 12) }' \
  | paste -sd, -)"

if [ -z "$tenants" ]; then
  echo "No meta tenants found for app $1" >&2
  exit 1
fi

echo "Meta tenants: $tenants"
./migrate.sh "$1" "$tenants"
