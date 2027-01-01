# Vision

DRAFT. Do not treat this file as the project's acceptance test until the maintainer approves it. Status, stories and dates do not live here.

## Why this exists

`krantikaridev.github.io` is the account's public web address: a short home page and the policy pages that apps and services built under this account must link to.

## Principles

- Every page is safe to be public forever: no personal data, client data or secrets.
- Plain static HTML that loads with no build step and no third-party script.
- A policy page says only what the app it covers really does, and changes only with the maintainer's approval.

## Non-goals

- A blog, a portfolio of client work, or analytics.
- Hosting project documents; those live in the Drive folder (`docs/DRIVE.md`).

## The test

A change aligns when it keeps every page accurate and public-safe, and an agent can check it from the repository and the published site.
A change should be resisted when it adds a build step, a tracker, private data, or a second place for a fact another page already owns.
