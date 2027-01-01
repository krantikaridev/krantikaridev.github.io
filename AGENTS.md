# Repository guidance for contributors and coding agents

Guidance for agents working in `krantikaridev/krantikaridev.github.io`, adopted from agent-repo-template (krantikaridev/self#3602). This repository is the public GitHub Pages site for the krantikaridev account.

## Start here

1. `index.html` is the home page. `privacy.html` is the privacy policy for the kaf-clone Google app (Drive uploads); other services may link to it.
2. Project artifacts and research live in this repository's matching Google Drive folder (`docs/DRIVE.md`).

## Guardrails

- This repository is public and everything in it is served on the web. Never commit secrets, personal data or client data.
- Do not change `privacy.html` without the maintainer's approval, because an app's consent screen points at it.
- Agent docs (`AGENTS.md`, `docs/`) are kept out of the published site by `_config.yml`. Keep them listed there.
- Shared skills live in https://github.com/krantikaridev/agent-skills and are not copied into this repository.
- Work on a branch and open a pull request. Never push `main`, never force-push.
- Keep changes small. Report exactly which checks ran; never state a check result unless the check was executed.
