#!/bin/bash
set -euo pipefail

# Installs the Agent Package Manager CLI (apm), which resolves apm.yml and
# deploys skills into .claude/skills/ and .agents/skills/. Pinned rather than
# tracking latest: apm is pre-1.0 and the lockfile format still moves.
APM_VERSION="0.42.0"

# The installer verifies the release archive's SHA-256, writes ~/.local/bin/apm
# and ~/.local/lib/apm, adds ~/.local/bin to PATH, and never runs sudo.
curl -fsSL https://aka.ms/apm-unix | sh -s -- "@v${APM_VERSION}"

echo "apm installed: $("$HOME/.local/bin/apm" --version)"

# The deployed skills are committed, so nothing needs installing here. This
# only confirms the checkout still matches apm.lock.yaml.
"$HOME/.local/bin/apm" install --frozen --target claude,agent-skills
