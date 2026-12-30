LIBS ?= ..
PACKAGE_COMPILER ?= $(if $(HL_BUILD),$(HL_BUILD)/hl,$(shell command -v hl))
include $(LIBS)/tooling/portable.mk
include $(wildcard $(addprefix $(LIBS)/,$(addsuffix /native/inputs.mk,archive crypto regex sqlite tls xml)))
include $(wildcard $(LIBS)/db/packages.mk $(LIBS)/postgres/packages.mk $(LIBS)/formats/build.mk)
include $(wildcard $(LIBS)/tls/tests/secure/packages.mk $(LIBS)/formats/tests/documents/packages.mk)
.PHONY: regex xml
package_manifest = sed -e 's|^tls = .*|tls = "$(shell awk -F'"' '/^version =/ {print $$2}' $(LIBS)/tls/hilen.toml)"|' \
                       -e 's|^crypto = .*|crypto = "$(shell awk -F'"' '/^version =/ {print $$2}' $(LIBS)/crypto/hilen.toml)"|'

.PHONY: package-libraries package-inputs package-scripts
package-scripts: regex xml
package-inputs: archive crypto sqlite postgres regex xml
	mkdir -p target/package-crypto target/package-tls target/package-sqlite target/package-postgres
	@set -eu; for name in web jwt otp; do \
		dest=target/release-$$name; mkdir -p "$$dest"; \
		cp $(LIBS)/$$name/*.hl "$$dest/"; \
		$(package_manifest) $(LIBS)/$$name/hilen.toml > "$$dest/hilen.toml"; \
	done

package-libraries: package-tls package-inputs
