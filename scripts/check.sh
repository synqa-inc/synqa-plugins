#!/bin/sh
# The one check command for this repo. Run it before every push:
#
#   sh scripts/check.sh
#
# CI runs exactly this script in the "Plugin checks" job, so a pass here means
# a pass there, once everything is committed. It needs Node 22 or newer and
# installs nothing. It never changes your files.
set -eu

cd "$(dirname "$0")/.."

command -v node >/dev/null 2>&1 || {
  printf '\nFAIL: Node isn'"'"'t installed. Install Node 22 or newer, then run this again.\n' >&2
  exit 1
}

printf '\n== Self-check of the plugin checker ==\n'
node --test .github/scripts/check-plugins.test.mjs

printf '\n== Check the plugins ==\n'
node .github/scripts/check-plugins.mjs

printf '\nPASS: all checks passed.\n'
