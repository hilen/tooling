PACKAGE_COMPILER ?= $(shell command -v hl)
.PHONY: test
test:
	@set -eu; \
	mkdir -p target; \
	work=$$(mktemp -d "$(CURDIR)/target/checks.XXXXXXXX"); \
	trap 'rm -rf "$$work"' EXIT; \
	if test -z "$(HILEN_FORMATS)" && test "$(NEEDS_FORMATS)" = yes; then \
		$(MAKE) -C ../formats formats; \
		export HILEN_FORMATS="$(abspath ../formats/target/hilen-formats)"; \
	fi; \
	cd "$$work"; \
	"$(PACKAGE_COMPILER)" run "$(CURDIR)/tests/checks"
