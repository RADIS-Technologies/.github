# Repository policies (RADIS-Technologies)

This document describes organization and repository governance for
**RADIS NextGen Technologies**.

## Repositories

| Repository | Product | Visibility | Hosting |
|------------|---------|------------|---------|
| `peoplio-backend`, `peoplio-frontend` | Peoplio | private | Railway, deployed from `main` |
| `peoplio-mobile` | Peoplio | private | App Store / Play Store builds, EAS updates |
| `peoplio-infra` | Peoplio | private | AWS CDK, kept for the AWS path |
| `campus-safe` | Campus-Safe | private | Railway (api, console), deployed from `main` |
| `radis-web` | RADIS home page | private | Railway, deployed from `main` |
| `playground` | Playground | private | Local only |
| `.github` | Org profile and policies | public | None |

## Plan constraints (current)

Org plan: **GitHub Free**.

| Feature | Private peoplio-* repos | Public `.github` |
|---------|-------------------------|------------------|
| Branch protection rules | ❌ Needs **GitHub Team** | ✅ Enabled on `main` |
| Repository rulesets | ❌ Needs **GitHub Team** | ✅ `Protect main` |
| Org-wide rulesets | ❌ Needs **GitHub Team** | — |
| Custom repository roles | ❌ Needs **Enterprise** | — |
| GitHub Advanced Security (CodeQL, secret scanning on private) | ❌ Not purchased | Secret scanning free on public |
| Dependabot alerts + security updates | ✅ | ✅ |
| Security configuration | ✅ `RADIS Free Baseline` | ✅ GitHub recommended |

After upgrading to **GitHub Team** (and optionally purchasing **Advanced Security**),
run:

```bash
./scripts/apply-team-protections.sh
```

## Repository policies (applied)

### Organization

- Default member permission: **read** (explicit team grants required for write+)
- New repositories inherit **RADIS Free Baseline** security configuration
- Members can still create repositories (adjust in Org Settings if you want to lock this)

### Per repository (peoplio-* + `.github`)

- Squash merge only (merge commit / rebase disabled)
- Delete head branch on merge
- Dependabot vulnerability alerts enabled
- Dependabot security updates enabled

### Advanced Security

- **Public** `.github`: secret scanning + push protection enabled
- **Private** peoplio-*: blocked until GHAS / Secret Protection is purchased

### Gaps today

Measured on 2026-12-05. Not yet aligned with the rules above:

| Repository | Squash only | Delete head branch on merge | Team grants |
|------------|-------------|-----------------------------|-------------|
| `campus-safe`, `radis-web`, `playground` | No (merge commit and rebase allowed) | No | None (owners only) |

Dependabot alerts are on for all repositories. Private repositories have no secret scanning
(needs Advanced Security) and no branch protection (needs GitHub Team). Align the three
repositories above when a second contributor joins or Team is bought.

## Repository roles (teams)

Standard GitHub roles via teams (custom roles unavailable on Free):

| Team | Role on peoplio-* | Role on `.github` |
|------|-------------------|-------------------|
| `peoplio-admins` | admin | admin |
| `org-admins` | admin | admin |
| `peoplio-maintainers` | maintain | maintain |
| `peoplio-developers` | write (push) | write |
| `peoplio-readers` | read (pull) | read |
| `radis-engineers` (legacy) | write | — |

Add people to teams under
https://github.com/orgs/RADIS-Technologies/teams

## Branch protection / rulesets

### `.github` (active now)

- Classic branch protection on `main`: 1 approving review, dismiss stale reviews,
  linear history, no force-push, no deletions, conversation resolution required,
  enforce for admins
- Ruleset **Protect main**: PR required (1 approval), squash only, block force-push
  and deletion (admins may bypass)

### peoplio-* (pending GitHub Team)

Script `scripts/apply-team-protections.sh` creates an identical ruleset on each
private product repository once Team is available.
