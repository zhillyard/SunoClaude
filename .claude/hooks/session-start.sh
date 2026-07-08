#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"

echo "SunoClaude session starting..."

# Verify agent files are present
AGENTS_DIR="$PROJECT_DIR/.claude/agents"
if [ ! -d "$AGENTS_DIR" ]; then
  echo "WARNING: .claude/agents/ directory not found" >&2
  exit 1
fi

AGENT_COUNT=$(ls "$AGENTS_DIR"/*.md 2>/dev/null | wc -l)
echo "Found $AGENT_COUNT agent definitions in $AGENTS_DIR"

# Check for python3 (used for YAML processing in some workflows)
if command -v python3 &>/dev/null; then
  echo "python3: $(python3 --version)"
else
  echo "WARNING: python3 not found"
fi

# Check for yq or python yaml (for lyrical-style.yaml processing)
if command -v yq &>/dev/null; then
  echo "yq: $(yq --version)"
elif python3 -c "import yaml" 2>/dev/null; then
  echo "PyYAML available for YAML processing"
else
  echo "Installing PyYAML for YAML processing..."
  pip3 install --quiet pyyaml 2>/dev/null || true
fi

echo "SunoClaude environment ready."
