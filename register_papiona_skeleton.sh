#!/usr/bin/env bash
set -euo pipefail

# Registers/updates the `papiona_skeleton` template for flutter_templify.
# This script uses absolute "real paths" resolved from the repo location.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"

TEMPLATE_NAME="papiona_skeleton"
SRC_TEMPLATE_DIR="${REPO_ROOT}/templify/${TEMPLATE_NAME}"

# Keep templates in a deterministic location inside THIS repo by default.
# (You can override by exporting FLUTTER_TEMPLIFY_PATH before running.)
DEFAULT_TEMPLIFY_HOME="${REPO_ROOT}/templify/.flutter_templify_home"
export FLUTTER_TEMPLIFY_PATH="${FLUTTER_TEMPLIFY_PATH:-$DEFAULT_TEMPLIFY_HOME}"

DEST_TEMPLATES_DIR="${FLUTTER_TEMPLIFY_PATH}/templates"
DEST_TEMPLATE_DIR="${DEST_TEMPLATES_DIR}/${TEMPLATE_NAME}"

if [[ ! -d "$SRC_TEMPLATE_DIR" ]]; then
  echo "Template source not found: $SRC_TEMPLATE_DIR" >&2
  exit 1
fi

mkdir -p "$DEST_TEMPLATES_DIR"

# Sync (update in place) so changes in repo are reflected.
rm -rf "$DEST_TEMPLATE_DIR"
cp -R "$SRC_TEMPLATE_DIR" "$DEST_TEMPLATE_DIR"

echo "Registered template:"
echo "- FLUTTER_TEMPLIFY_PATH=$FLUTTER_TEMPLIFY_PATH"
echo "- $DEST_TEMPLATE_DIR"

