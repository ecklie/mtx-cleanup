# Getting Started

Minimum project to run cds-mtx-migrate command

run `npm install`
run `cds-mtx-migrate <app>` to run the cleanup of migrated tenants. `<app>` is the application that your service-manager instance is bound to.
The script currently runs the `dry` mode. For real cleanup, remove the `--dry` parameter from the script.
