CLANG_FORMAT_SOURCE := $(dir $(lastword $(MAKEFILE_LIST))).clang-format

.PHONY: clang-format-config
clang-format-config:
	cmp -s "$(CLANG_FORMAT_SOURCE)" .clang-format || cp "$(CLANG_FORMAT_SOURCE)" .clang-format
