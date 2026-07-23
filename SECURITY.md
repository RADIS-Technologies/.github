# Security Policy

RADIS NextGen Technologies takes the security of our products and infrastructure
seriously. This policy applies across all repositories in the
**RADIS-Technologies** organization.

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

If private reporting is not available on a given repository, contact an
organization owner via a private channel and reference this policy.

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
