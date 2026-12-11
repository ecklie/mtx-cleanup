# Script to clean up legacy containers

Minimum project to run cds-mtx-migrate command

run `npm install`
run `cds-mtx-migrate <app> [tenant]` to run the cleanup of migrated tenants. `<app>` is the application that your service-manager instance is bound to. `[tenant]` is the tenant to clean up, or `'*'` (quoted) for all tenants. Defaults to `'*'` if omitted.
The script currently runs the `dry` mode. For real cleanup, remove the `--dry` parameter from the script.

## Automatic cleanup of all existing `TENANT-xxxx-META` containers

If you have not done so already, also install the [mtx-tool](https://www.npmjs.com/package/@cap-js-community/mtx-tool).

Then, run `cleanupMeta.sh <app>`
