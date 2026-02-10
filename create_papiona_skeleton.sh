#!/usr/bin/env bash
set -euo pipefail

# Creates a new Flutter project using the Papiona skeleton template.
#
# Usage:
#   ./templify/create_papiona_skeleton.sh
#
# Notes:
# - `flutter_templify` prompts for project/domain; this script launches it interactively.
# - We intentionally set FLUTTER_TEMPLIFY_PATH to an absolute path inside this repo,
#   so the template works without per-machine env var setup.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"

# Ensure flutter_templify exists (install if missing).
if ! command -v flutter_templify >/dev/null 2>&1; then
  echo "flutter_templify not found. Installing..."
  dart pub global activate flutter_templify
  export PATH="$PATH:$HOME/.pub-cache/bin"
fi

# Register/update the template into the templify home.
"${REPO_ROOT}/templify/register_papiona_skeleton.sh"

echo
echo "Starting project generation (you will be prompted)..."
echo "Tip: project_name must match: ^[a-z]{1,}[a-z0-9_-]{0,}$"
echo

flutter_templify create papiona_skeleton

