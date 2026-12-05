# Security Policy

RADIS NextGen Technologies takes the security of our products and infrastructure
seriously. This policy applies across all repositories in the
**RADIS-Technologies** organization.

## Scope

All repositories in the organization, including:

| Product | Repositories |
|---------|--------------|
| Peoplio | `peoplio-backend`, `peoplio-frontend`, `peoplio-mobile`, `peoplio-infra` |
| Campus-Safe | `campus-safe` |
| RADIS home page | `radis-web` (live at radisnext.com) |
| Playground | `playground` (internal automation) |

Also in scope: the production services of these products and the domains we operate for them.

## Supported versions

Security updates are provided for the **main** (and, where present, actively
maintained release) branches of each product. Older or abandoned branches may
not receive fixes.

## Reporting a vulnerability

**Please do not report security vulnerabilities through public GitHub issues,
discussions, or pull requests.**

### Preferred: GitHub Private Vulnerability Reporting

1. Open the affected repository on GitHub.
2. Go to **Security → Advisories → Report a vulnerability** (or use
   **Report a vulnerability** on the Security tab, if enabled).
3. Include as much detail as you can (see below).

Private repositories may not offer the advisory form. In that case, or if you cannot
reach one, email **contact@radisnext.com** with "Security" in the subject and reference
this policy. Do not put exploit details in a public channel.

### What to include

- Product / repository name (e.g. `peoplio-backend`)
- Type of issue (e.g. auth bypass, injection, data exposure)
- Affected component, version, or commit if known
- Steps to reproduce (PoC welcome; keep it minimal and non-destructive)
- Impact assessment (confidentiality, integrity, availability)
- Your preferred contact for follow-up

### What to expect

- We will acknowledge receipt as soon as practicable.
- We will investigate and keep you informed of progress when possible.
- Please give us a reasonable window to fix and release before any public
  disclosure.
- We may ask for clarification or a coordinated disclosure timeline.

## How we protect the code and data

- Secrets (`.env`, keys, credentials, customer data) are never committed. Secret scanning with
  push protection is on for public repositories; for private repositories it needs GitHub
  Advanced Security, which is not purchased yet (see
  [REPOSITORY_POLICIES.md](./REPOSITORY_POLICIES.md)). Until then, check every diff by hand.
- Dependabot vulnerability alerts are enabled on every repository.
- Peoplio isolates each customer company in its own database, and every request is resolved to
  a tenant from the signed-in user's token. Cross-tenant access is treated as a critical issue.
- Customer uploads are stored per tenant in object storage, never on a server's local disk.

Findings in any of these areas are in scope and welcome.

## Safe harbor

We will not pursue legal action against researchers who:

- Make a good-faith effort to avoid privacy violations, data destruction, and
  service disruption
- Do not exploit the issue beyond what is needed to demonstrate it
- Report findings promptly through the channels above

## Out of scope (examples)

- Social engineering of RADIS staff or customers
- Physical attacks against facilities or devices
- Denial-of-service that disrupts production without a clear vulnerability
- Reports of missing best-practice headers without a demonstrated impact
  (still appreciated; prioritize real exploitable issues)

Thank you for helping keep RADIS products and our customers safe.
