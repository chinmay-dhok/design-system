#!/usr/bin/env bash
set -euo pipefail

# Sync canonical strict-CSP ecosystem-ui assets from design-system/dist into sibling repos.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIST_DIR="$(cd "$SCRIPT_DIR/../dist" && pwd)"
REPOS_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

if [ -d "$REPOS_ROOT/learning/assets" ]; then
  cp "$DIST_DIR/eco-nav.css" "$REPOS_ROOT/learning/assets/eco-nav.css"
  cp "$DIST_DIR/eco-nav.js" "$REPOS_ROOT/learning/assets/eco-nav.js"
  echo "Synced -> learning/assets/eco-nav.{css,js}"
fi

echo "Done. Review git diffs in target repositories and open PRs."
