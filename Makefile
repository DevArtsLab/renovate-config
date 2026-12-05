.PHONY: check

check:
	npx --yes -p renovate renovate-config-validator default.json
