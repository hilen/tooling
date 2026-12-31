PACKAGE_COMPILER ?= $(shell command -v hl)
.PHONY: test
test:
	@set -eu; \
	mkdir -p target; \
	work=$$(mktemp -d "$(CURDIR)/target/checks.XXXXXXXX"); \
	trap 'rm -rf "$$work"' EXIT; \
	cd "$$work"; \
	"$(PACKAGE_COMPILER)" run "$(CURDIR)/tests/checks"
