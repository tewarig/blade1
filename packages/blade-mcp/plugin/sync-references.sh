#!/bin/bash
# Syncs knowledgebase docs into the plugin's references directory.
# Run this from the blade-mcp package root whenever the knowledgebase is updated.

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
KB="$SCRIPT_DIR/../knowledgebase"
REF="$SCRIPT_DIR/skills/blade/references"

echo "Syncing knowledgebase → $REF"

rm -rf "$REF"
mkdir -p "$REF/components" "$REF/patterns" "$REF/general"

cp "$KB/components/"*.md "$REF/components/"
cp "$KB/patterns/"*.md   "$REF/patterns/"
cp "$KB/general/"*.md    "$REF/general/"

echo "Done. $(ls "$REF/components" | wc -l | tr -d ' ') components, $(ls "$REF/patterns" | wc -l | tr -d ' ') patterns, $(ls "$REF/general" | wc -l | tr -d ' ') general docs."
