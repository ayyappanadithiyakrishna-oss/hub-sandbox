# Hub sandbox

Copy of the devcontainer and runner bundle for the public sandbox repo. A Codespace installs it via `.devcontainer/install.sh`.

- `.devcontainer/`: devcontainer config, install script (pinned CLIs, bubblewrap, runner), start script.
- `hub-runner/`: generated single-file runner CLI (`dist/hub-runner.mjs`) and its `package.json`. Do not hand-edit.

Regenerate the bundle from the repo root (source: `apps/runner/src`, `@hub/core` and `zod` inlined, Node 22):

    npm run bundle:sandbox -w apps/runner

Publish (the sandbox repo must be a copy of this folder):

1. Commit the regenerated `sandbox/` in the hub repo.
2. Push `sandbox/` to the public sandbox repo (`SANDBOX_REPO`) as its root.
3. Pin `SANDBOX_REF` to that exact commit SHA, not a branch, so Codespaces run reviewed code.

No secrets live here. Credentials are issued at start by `hub-runner provision` using a one-time code. Never commit tokens, PATs or `.dev.vars`.
