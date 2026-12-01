#!/bin/bash
# Pinned CLIs (spike: Claude Code 2.1.322, Codex 0.167.2) and the runner build shipped in this repo.
set -euo pipefail
# runner's Linux sandbox runs commands under bwrap
sudo apt-get update && sudo apt-get install -y --no-install-recommends bubblewrap
npm install -g @anthropic-ai/claude-code@2.1.322 @openai/codex@0.167.2
npm install -g ./hub-runner   # built from apps/runner; see README
# Prompt 2.3: the commit this codespace was built from. The runner reports it at provision; the Hub flags a stale sandbox.
mkdir -p ~/.config/hub-runner && git rev-parse HEAD > ~/.config/hub-runner/image-sha || true
