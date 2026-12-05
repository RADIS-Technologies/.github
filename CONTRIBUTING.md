# Contributing to RADIS-Technologies

Thank you for contributing. This organization hosts **multiple products**. Follow
the guidelines for the product repository you are changing.

## Before you start

1. Confirm which **product** and **repository** you are targeting (e.g. Peoplio
   backend vs frontend).
2. Read that repository’s own `README.md` / `CONTRIBUTING.md` / `CLAUDE.md` if
   present — product docs override these org defaults when they conflict.
3. Follow the [Code of Conduct](./CODE_OF_CONDUCT.md).

## Issues

- Open bugs and feature requests on the **relevant product repository**, not on
  this `.github` repo.
- Include reproduction steps, expected vs actual behavior, and environment
  details (OS, Node version, tenant/role if HRMS-related).
- Security issues: see [SECURITY.md](./SECURITY.md) — do **not** file public issues.

## Pull requests

- Branch from `main` (or the repo’s documented default).
- Keep PRs focused: one logical change per PR when practical.
- Run the repository’s verify/test scripts before requesting review (typically
  `npm run verify` where available).
- Describe **why** the change is needed, not only what changed.
- Do not commit secrets (`.env`, keys, credentials).

## Standards across products

- Use the Node version in the repository's `.nvmrc` (Node 26 across the organization).
- Commit messages follow Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).
- Test what your change touches (lint, typecheck and the related tests). Run a full suite only
  when a maintainer asks for it or before a release.
- Comment only for a non-obvious reason (a constraint, a workaround, an invariant). Do not
  restate the code or leave commented-out code.
- A change to a flow, setting or behaviour also updates that product's docs and tests in the
  same pull request.
- GitHub Actions workflows are not used for now. Verify locally before you open the pull request.
- Merging to `main` of a deployed repository (`radis-web`, `campus-safe`, Peoplio) can ship to
  production. Treat approval accordingly.

## Code review

- Be respectful and specific.
- Prefer actionable comments tied to correctness, security, or maintainability.
- Authors should respond to feedback or explain constraints.

## Multi-product note

Do not assume Peoplio conventions apply to a future product in this org. Each
application may use different stacks, release processes, and module layouts —
always check that product’s docs first.
