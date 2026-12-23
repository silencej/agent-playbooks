ODOO_SKILL_ROOT := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
ODOO_NODE ?= node

.PHONY: save-api check-api rekey-api link-project odoo-save-api odoo-check-api odoo-rekey-api

save-api: odoo-save-api

check-api: odoo-check-api

rekey-api: odoo-rekey-api

link-project:
	@test -n "$(PROJECT_DIR)" || { echo 'Set PROJECT_DIR to the project folder.' >&2; exit 2; }
	$(ODOO_NODE) "$(ODOO_SKILL_ROOT)scripts/link-project.mjs" "$(PROJECT_DIR)"

odoo-save-api:
	$(ODOO_NODE) "$(ODOO_SKILL_ROOT)scripts/odoo-config.mjs" save

odoo-check-api:
	$(ODOO_NODE) "$(ODOO_SKILL_ROOT)scripts/odoo-config.mjs" check

odoo-rekey-api:
	$(ODOO_NODE) "$(ODOO_SKILL_ROOT)scripts/odoo-config.mjs" rekey
