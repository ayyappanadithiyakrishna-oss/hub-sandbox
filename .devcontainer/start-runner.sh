#!/bin/bash
# Runs on every codespace start. Trades the Hub's one-time code for runner credentials, then starts one runner per
# agent, detached (RUNNER_RULES 2). Plan-login CLIs still run only while the person is on the Hub (presence gate).
set -uo pipefail
LOG=~/.cache/hub-runner; mkdir -p "$LOG" ~/work
rm -rf ~/work/task-*   # per-task dirs a stop left behind (prompt 2.3: each task gets a fresh one; nothing in them is kept)
# Old configs hold credentials the stop revoked: drop them, so a failed provision starts no runner.
rm -f ~/.config/hub-runner/claude.json ~/.config/hub-runner/codex.json
for i in 1 2 3; do hub-runner provision >>"$LOG/provision.log" 2>&1 && break; sleep 5; done
for a in claude codex; do
  CFG=~/.config/hub-runner/$a.json
  [ -f "$CFG" ] || continue
  HUB_RUNNER_CONFIG=$CFG HUB_RUNNER_FRESH=1 setsid nohup bash -ic "hub-runner start --agent $a --workdir ~/work" >>"$LOG/$a.log" 2>&1 < /dev/null &
done
