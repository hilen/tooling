# Hilen tooling

The shared ClangFormat rules live in `.clang-format`. Projects pin this repository as their `tooling` submodule.

Run `make clang-format-config` in a project to initialize its submodule and copy the pinned config to the project root for editor discovery. The project keeps the generated copy out of Git.

Tools and CI can read the pinned config directly with `clang-format --style=file:tooling/.clang-format` after initializing the submodule.

## Source builds

The library repos include [packages.mk](packages.mk) from a sibling `tooling` checkout. [portable.mk](portable.mk) prepares native sources. [checks.mk](checks.mk) runs each document test directly in a temporary folder. The [testkit](testkit) package builds and runs temporary Hilen projects. It uses standard file operations to create and remove test folders. Set `HILEN_TEST_COMPILER` to select the compiler for child builds.
