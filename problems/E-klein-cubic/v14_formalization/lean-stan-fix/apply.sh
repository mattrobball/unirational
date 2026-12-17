#!/bin/bash
# Copy the lean-stan emitter/config fixes into a lean-stan checkout.
set -euo pipefail
DEST="${1:-$HOME/lean-stan}"
HERE="$(cd "$(dirname "$0")" && pwd)"
cp "$HERE/Stan/EmitStandalone.lean" "$DEST/Stan/EmitStandalone.lean"
cp "$HERE/Stan/ComparatorConfig.lean" "$DEST/Stan/ComparatorConfig.lean"
cp "$HERE/Stan/EmitBoundary.lean" "$DEST/Stan/EmitBoundary.lean"
cp "$HERE/Stan.lean" "$DEST/Stan.lean"
cp "$HERE/StanBoundary.lean" "$DEST/StanBoundary.lean"
cp "$HERE/README.md" "$DEST/README.md"
echo "copied emitter/config fixes into $DEST"
