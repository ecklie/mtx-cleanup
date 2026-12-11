#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $0 <app> [tenant|'*']" >&2
  exit 1
fi

cf env "$1" | node -e '
  const fs = require("node:fs");
  const output = fs.readFileSync(0, "utf8");
  const match = output.match(/^VCAP_SERVICES:\s*(\{[\s\S]*?^\})/m);
  if (!match) {
    console.error("VCAP_SERVICES not found in cf env output");
    process.exit(1);
  }
  const env = { VCAP_SERVICES: JSON.parse(match[1]) };
  fs.writeFileSync("default-env.json", JSON.stringify(env, null, 2) + "\n", { mode: 0o600 });
  fs.chmodSync("default-env.json", 0o600);
'

NODE_ENV=production npx -p @sap/cds-mtxs@3.9.9 cds-mtx-migrate "${2:-*}" --dry --cleanup
