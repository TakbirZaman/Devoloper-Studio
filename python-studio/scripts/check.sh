#!/usr/bin/env bash
# Run the standard Python quality gate. Skips tools that aren't installed and says so.
set -u
run() { echo "==> $*"; "$@"; }
pre=""; command -v uv >/dev/null 2>&1 && [ -f uv.lock ] && pre="uv run"
fail=0
if $pre ruff --version >/dev/null 2>&1; then
  run $pre ruff check . || fail=1
  run $pre ruff format --check . || fail=1
else echo "SKIP ruff (not installed)"; fi
if $pre mypy --version >/dev/null 2>&1; then run $pre mypy . || fail=1
elif $pre pyright --version >/dev/null 2>&1; then run $pre pyright || fail=1
else echo "SKIP type checker (mypy/pyright not installed)"; fi
if $pre pytest --version >/dev/null 2>&1; then run $pre pytest -q || fail=1
else echo "SKIP pytest (not installed)"; fi
exit $fail
