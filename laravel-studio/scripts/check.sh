#!/usr/bin/env bash
# Run the standard Laravel quality gate. Skips tools that aren't installed and says so.
set -u
run() { echo "==> $*"; "$@"; }
fail=0
if [ -x vendor/bin/pint ]; then run vendor/bin/pint --test || fail=1
else echo "SKIP pint (not installed)"; fi
if [ -x vendor/bin/phpstan ]; then run vendor/bin/phpstan analyse --memory-limit=1G || fail=1
else echo "SKIP phpstan/larastan (not installed)"; fi
if [ -f artisan ]; then run php artisan test --parallel || run php artisan test || fail=1
elif [ -x vendor/bin/pest ]; then run vendor/bin/pest || fail=1
else echo "SKIP tests (no artisan or pest found)"; fi
if command -v composer >/dev/null 2>&1; then run composer audit || fail=1
else echo "SKIP composer audit (composer not installed)"; fi
exit $fail
