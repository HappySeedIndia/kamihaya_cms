#!/usr/bin/env bash
#
# Runs the profile's PHPUnit tests after scripts/tests/setup.sh.
#
# Usage: scripts/tests/phpunit.sh [phpunit arguments]
#   With no path argument it runs every test under the profile's modules.
#   Example: scripts/tests/phpunit.sh --group kamihaya_cms_auth
#
# Environment:
#   SIMPLETEST_DB        Database URL. Defaults to a SQLite file in
#                        web/sites/simpletest. CI sets a MariaDB URL.
#   SIMPLETEST_BASE_URL  Web server URL for functional tests.
#   PHP_BIN              PHP binary. Defaults to "php".

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

# On PHP 8.4, libraries behind drupal/cloud and drupal/diff raise PHP's own
# E_DEPRECATED notices while their files compile, and every test errors.
# Hide E_DEPRECATED only. E_USER_DEPRECATED, which Drupal and PHPUnit use,
# stays visible. The leading ":" keeps PHP's default scan directory, so the
# extensions set up there still load.
export PHP_INI_SCAN_DIR=":$ROOT/scripts/tests/php-ini"

mkdir -p web/sites/simpletest/browser_output
export SIMPLETEST_DB="${SIMPLETEST_DB:-sqlite://localhost/$ROOT/web/sites/simpletest/test.sqlite}"
export SIMPLETEST_BASE_URL="${SIMPLETEST_BASE_URL:-http://127.0.0.1:8888}"
export BROWSERTEST_OUTPUT_DIRECTORY="${BROWSERTEST_OUTPUT_DIRECTORY:-$ROOT/web/sites/simpletest/browser_output}"

has_path=false
for arg in "$@"; do
  [[ "$arg" != -* && -e "$arg" ]] && has_path=true
done

args=("$@")
if [[ "$has_path" == false ]]; then
  # Point PHPUnit at the profile only. --testsuite kernel would also run the
  # tests of every contrib module.
  args+=("web/profiles/kamihaya_cms/modules")
fi

exec "${PHP_BIN:-php}" -d memory_limit=-1 vendor/bin/phpunit \
  -c web/core/phpunit.xml.dist "${args[@]}"
