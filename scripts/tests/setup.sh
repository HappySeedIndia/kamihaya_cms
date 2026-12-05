#!/usr/bin/env bash
#
# Builds a standalone Drupal site from this repo so the profile's PHPUnit
# tests can run. Used by CI (.github/workflows/phpunit.yml) and local runs.
#
# Usage: scripts/tests/setup.sh [--fresh]
#   --fresh  Resolve dependencies again (composer update) instead of
#            installing from composer.lock. CI uses this, because the lock
#            needs PHP 8.4.1 or newer and CI also runs on PHP 8.3.
#
# Afterwards run the tests with scripts/tests/phpunit.sh.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

COMPOSER="${COMPOSER_BIN:-composer}"

if [[ "${1:-}" == "--fresh" ]]; then
  $COMPOSER update --no-interaction --no-progress --prefer-dist
else
  $COMPOSER install --no-interaction --no-progress --prefer-dist
fi

# Drupal finds the profile under web/profiles/kamihaya_cms. Link each
# top-level item of the repo there, except the build output itself.
PROFILE_DIR="web/profiles/kamihaya_cms"
mkdir -p "$PROFILE_DIR"
shopt -s dotglob nullglob
for item in *; do
  case "$item" in
    .git|web|vendor|recipes|node_modules|.DS_Store) continue ;;
  esac
  ln -sfn "../../../$item" "$PROFILE_DIR/$item"
done

echo "Test site ready. Run scripts/tests/phpunit.sh to run the tests."
