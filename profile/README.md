# RADIS NextGen Technologies

**RADIS-Technologies** builds and operates multiple software products in parallel.
Each product lives in its own set of repositories, with clear ownership, release
cadence, and stack choices — while sharing company-wide engineering standards.

---

## Products

### Peoplio — HRMS portal

Multi-tenant HR management SaaS (people, leave, attendance, payroll workflows,
and more). Web, API, mobile, and infrastructure are split across dedicated repos:

| Repo | Role |
|------|------|
| [peoplio-backend](https://github.com/RADIS-Technologies/peoplio-backend) | API & domain services |
| [peoplio-frontend](https://github.com/RADIS-Technologies/peoplio-frontend) | Web application |
| [peoplio-mobile](https://github.com/RADIS-Technologies/peoplio-mobile) | Native mobile companion |
| [peoplio-infra](https://github.com/RADIS-Technologies/peoplio-infra) | Cloud infrastructure (AWS CDK) |

### Future products

This organization is intentionally **multi-application**. Additional products will
appear here as first-class peers of Peoplio — not as subfolders of a single app.

---

## Organization standards

Community and security defaults for all repositories live in this
[`.github`](https://github.com/RADIS-Technologies/.github) repository:

- [SECURITY.md](https://github.com/RADIS-Technologies/.github/blob/main/SECURITY.md) — vulnerability reporting
- [CODE_OF_CONDUCT.md](https://github.com/RADIS-Technologies/.github/blob/main/CODE_OF_CONDUCT.md) — expected behavior
- [CONTRIBUTING.md](https://github.com/RADIS-Technologies/.github/blob/main/CONTRIBUTING.md) — how to contribute
- [SUPPORT.md](https://github.com/RADIS-Technologies/.github/blob/main/SUPPORT.md) — how to get help

Product-specific setup and architecture docs live in each product’s own repos.
