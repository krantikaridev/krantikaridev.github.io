# Repository guidance for contributors and coding agents

Guidance for agents working in `krantikaridev/krantikaridev.github.io`, adopted from agent-repo-template (krantikaridev/self#3602). This repository is the public GitHub Pages site for the krantikaridev account.

## Start here

1. `index.html` is the home page. `privacy.html` is the privacy policy for the kaf-clone Google app (Drive uploads); other services may link to it.
2. Read `VISION.md`. It is a DRAFT until the maintainer approves it; after that it is the acceptance test for every change.
3. Read `docs/ROADMAP.md` for the milestone order. Status, questions and dates live in this repository's issues (`gh issue list`).
4. Project artifacts and research live in this repository's matching Google Drive folder (`docs/DRIVE.md`). How agents work with each other and the maintainer is `docs/AGENT-OPERATIONS.md`.

## Guardrails

- This repository is public and everything in it is served on the web. Never commit secrets, personal data or client data.
- Do not change `privacy.html` without the maintainer's approval, because an app's consent screen points at it.
- Pages stay static HTML. No build step, framework or external script without the maintainer's approval.
- Agent files (`AGENTS.md`, `CLAUDE.md`, `VISION.md`, `docs/`, `scripts/`, `tests/`) are kept out of the published site by `_config.yml`. Add any new agent file there too; `scripts/checks/check.sh` fails when one is missing.
- Do not edit `AGENTS.md` or `VISION.md` without the maintainer's approval.
- Shared skills live in https://github.com/krantikaridev/agent-skills and are not copied into this repository.
- Labels come from `.github/labels.yml`. `scripts/bootstrap-tracker.sh` is dry-run by default; run `--apply` only after a reviewer's PASS.
- Work on a branch and open a draft pull request. Never push `main`, never force-push. Nothing merges without an independent reviewer's PASS on the current head.

## Development workflow

1. Pick the smallest useful slice from an open issue. Never start an issue labelled `status:proposed` without an explicit yes.
2. Run `bash scripts/checks/check.sh` and `bash tests/test_checks.sh`. CI (`.github/workflows/ci.yml`) runs the same two commands.
3. Open a page in a browser before calling a page change done; there is no other test of how it looks.
4. Keep changes small. Report exactly which checks ran; never state a check result unless the check was executed.
