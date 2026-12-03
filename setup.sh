#!/usr/bin/env bash
# Compatibility entry point; the canonical setup lives in .devcontainer/setup.sh.
set -euo pipefail
exec bash "$(dirname "$0")/.devcontainer/setup.sh"
