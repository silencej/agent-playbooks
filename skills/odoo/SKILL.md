---
name: ap-odoo
description: Set up, troubleshoot, and use Odoo external APIs, especially Odoo 19 JSON-2 integrations. Use for Odoo API authentication, CRM integration, or API configuration; do not use for general Odoo end-user workflows.
---

# Odoo API integration

Use this skill to configure or integrate with an Odoo external API.
Confirm the Odoo version, deployment type, target database, required models, and intended read or write operations before choosing an API path.

For Odoo Online, confirm that the subscription supports external API access; Odoo documents this for Custom plans.
Use a dedicated integration user with only the access rights required by the integration.

## Credentials

Never ask the user to paste an Odoo API key or credential-store passphrase into chat.
Never store credentials, customer data, or session output in this skill or another repository.
Use the bundled Makefile to enter the API key through a hidden terminal prompt and encrypt it in a user-local config file.
The Makefile resolves its helper script relative to the skill directory, so its targets also work when a project Makefile includes it.

- Run `make -C <path-to-this-skill> save-api` to save the Odoo URL, optional database name, and API key.
- Run `make -C <path-to-this-skill> check-api` to verify the Odoo version endpoint and JSON-2 authentication.
- Run `make -C <path-to-this-skill> rekey-api` to change the local encryption passphrase without changing the Odoo API key.
- The helper stores the encrypted envelope under `~/.config/odoo/api-credentials.enc` with restrictive directory and file permissions.
- The encryption passphrase is prompted without echo and is never saved.
- Set `ODOO_CONFIG_DIR` only when the user needs a different user-local credential directory; keep it outside all repositories.

### Project Makefile

Generate or connect a project Makefile by running:

```sh
make -C ~/.agents/skills/ap-odoo link-project PROJECT_DIR=/path/to/project
```

The command creates a project Makefile if none exists or appends a marked include block to an existing one.
It leaves existing project Makefile content intact and can be run again safely.
Then run `make odoo-save-api`, `make odoo-check-api`, or `make odoo-rekey-api` from the project root.
The project Makefile includes the shared Odoo Makefile, which calls the helper script in the skill directory, so the project needs no copies or symlinks of either file.
Use the installed Odoo skill path after `-C` if the shared skills directory is customized.
If the skill is installed outside `~/.agents/skills/ap-odoo`, update `ODOO_SKILL_DIR` in the generated Makefile block to that path.

Do not put API keys in command arguments, shell history, environment dumps, logs, examples, or Git-tracked files.
When a credential is lost or exposed, revoke it in Odoo and create a replacement.

## JSON-2 workflow

For Odoo 19, use the external JSON-2 API with `Authorization: bearer <API_KEY>` and POST requests to `/json/2/<model>/<method>`.
Discover the canonical Odoo origin through `/web/version` before sending JSON-2 POST requests so redirects do not change the request method.
Send `X-Odoo-Database` only when the deployment requires database selection for a shared host.
Use the instance's `/doc` page to verify available models, methods, and fields before building an integration.

For CRM records, inspect the `crm.lead` and `crm.tag` models and confirm the exact fields and access rights before writing.
Check for existing records and define duplicate handling before importing a batch.
Make CRM writes only when the user has authorized that specific operation and its scope.

## Troubleshooting and reporting

Separate credential-store decryption failures from HTTP/API failures.
Interpret status codes with the configured URL, the `/web/version` result, the Odoo plan, and the integration user's permissions.
Keep diagnostics minimal and sanitized; do not print response bodies that could contain private Odoo data or debug traces.
Report the tested Odoo version, canonical host, operation, status, and any remaining blocker without exposing credentials or customer records.
