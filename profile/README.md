# RADIS NextGen Technologies

**RADIS-Technologies** builds and operates multiple software products in parallel.
Each product lives in its own set of repositories, with clear ownership, release
cadence, and stack choices — while sharing company-wide engineering standards.

---

## Products

| Product | What it is | Repositories |
|---------|------------|--------------|
| **Peoplio** | Multi-tenant HR and field-sales SaaS: people, leave, attendance, payroll workflows, field teams, AI assistant | [backend](https://github.com/RADIS-Technologies/peoplio-backend) · [frontend](https://github.com/RADIS-Technologies/peoplio-frontend) · [mobile](https://github.com/RADIS-Technologies/peoplio-mobile) · [infra](https://github.com/RADIS-Technologies/peoplio-infra) |
| **Campus-Safe** | Network filtering and attribution for institutions (prototype) | [campus-safe](https://github.com/RADIS-Technologies/campus-safe) |
| **RADIS home page** | Public site of RADIS Next Gen Technologies, [radisnext.com](https://radisnext.com) | [radis-web](https://github.com/RADIS-Technologies/radis-web) |
| **Playground** | Internal WhatsApp monthly payment checklist automation | [playground](https://github.com/RADIS-Technologies/playground) |

### Peoplio

Four independent repositories, one per stack:

| Repo | Role | Stack |
|------|------|-------|
| [peoplio-backend](https://github.com/RADIS-Technologies/peoplio-backend) | API and domain services, database per tenant | Express, TypeScript, MongoDB |
| [peoplio-frontend](https://github.com/RADIS-Technologies/peoplio-frontend) | Web application | React, Vite |
| [peoplio-mobile](https://github.com/RADIS-Technologies/peoplio-mobile) | iOS and Android companion | React Native, Expo |
| [peoplio-infra](https://github.com/RADIS-Technologies/peoplio-infra) | Cloud infrastructure as code (kept for the AWS path) | AWS CDK |

### Campus-Safe

A pnpm monorepo: control plane API (Fastify, Postgres with row-level security), signed policy
bundles, and a DNS data plane (dnsdist). Design and research are in the repo's `docs/`.

### Hosting

Production services run on Railway, one project per product, deployed from `main`.

### More products

The organization is intentionally **multi-application**. New products arrive as first-class
peers, each with its own repositories, README and release cadence.

---

## Organization standards

Community and security defaults for all repositories live in this
[`.github`](https://github.com/RADIS-Technologies/.github) repository:

- [SECURITY.md](https://github.com/RADIS-Technologies/.github/blob/main/SECURITY.md) — vulnerability reporting
- [CODE_OF_CONDUCT.md](https://github.com/RADIS-Technologies/.github/blob/main/CODE_OF_CONDUCT.md) — expected behavior
- [CONTRIBUTING.md](https://github.com/RADIS-Technologies/.github/blob/main/CONTRIBUTING.md) — how to contribute
- [SUPPORT.md](https://github.com/RADIS-Technologies/.github/blob/main/SUPPORT.md) — how to get help

Product-specific setup and architecture docs live in each product’s own repos.
