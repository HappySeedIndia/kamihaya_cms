#!/usr/bin/env bash
#
# Runs PHPCS (phpcs.xml.dist) and PHPStan (phpstan.neon) after
# scripts/tests/setup.sh. Both always run; the script fails if either fails.
#
# Usage: scripts/tests/lint.sh
#
# Environment:
#   PHP_BIN  PHP binary. Defaults to "php".

set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

# Same reason as in phpunit.sh: hide PHP's own E_DEPRECATED notices from
# vendor code on PHP 8.4.
export PHP_INI_SCAN_DIR=":$ROOT/scripts/tests/php-ini"
PHP="${PHP_BIN:-php}"

status=0

echo "== PHPCS"
"$PHP" -d memory_limit=-1 vendor/bin/phpcs || status=1

echo "== PHPStan"
"$PHP" -d memory_limit=-1 vendor/bin/phpstan analyse --no-progress || status=1

exit $status
