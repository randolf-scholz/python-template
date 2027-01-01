#!/usr/bin/env just --justfile
# Requires only `just` and `uv`; all other tools are run through `uvx`.
set minimum-version := "1.59.0"
set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

prek := "uvx prek"
pyrefly := "uvx pyrefly"
ruff := "uvx ruff"
tombi := "uvx tombi"
ty := "uvx ty"

[doc("List available commands.")]
help:
    @just --justfile {{ quote(justfile()) }} --list --unsorted

[doc("Set up a fresh clone: sync the environment and install the git hooks.")]
[group("development")]
setup:
    {{ prek }} "install"

[doc("Run prek; by default, runs all hooks on all files.")]
[group("lint")]
prek *args:
    {{ prek }} {{ if args == "" { "run -a" } else { '"$@"' } }}

[doc("Run Ruff.")]
[group("lint")]
ruff *args:
    {{ ruff }} check "$@"

[doc("Run tombi (TOML linter).")]
[group("lint")]
tombi *args:
    {{ tombi }} lint "$@"

[doc("Run ty.")]
[group("lint")]
ty *args:
    {{ ty }} check "$@"

[doc("Run Pyrefly.")]
[group("lint")]
pyrefly *args:
    {{ pyrefly }} check "$@"

[doc("Organize imports and format Python and TOML files.")]
format:
    {{ ruff }} check --select I --fix
    {{ ruff }} format
    {{ tombi }} format
