#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $0 <app> [tenant|'*']" >&2
  exit 1
fi

vcap_services="$(cf env "$1" | node -e '
  const fs = require("node:fs");
  const output = fs.readFileSync(0, "utf8");
  const match = output.match(/^VCAP_SERVICES:\s*(\{[\s\S]*?^\})/m);
  if (!match) {
    console.error("VCAP_SERVICES not found in cf env output");
    process.exit(1);
  }
  process.stdout.write(JSON.stringify(JSON.parse(match[1])));
')"

VCAP_SERVICES="$vcap_services" NODE_ENV=production npx -p @sap/cds-mtxs@3.9.9 cds-mtx-migrate "${2:-*}" --dry --cleanup
