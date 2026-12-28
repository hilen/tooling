# Hilen tooling

The shared ClangFormat rules live in `.clang-format`. Projects pin this repository as their `tooling` submodule.

Run `make clang-format-config` in a project to initialize its submodule and copy the pinned config to the project root for editor discovery. The project keeps the generated copy out of Git.

Tools and CI can read the pinned config directly with `clang-format --style=file:tooling/.clang-format` after initializing the submodule.
