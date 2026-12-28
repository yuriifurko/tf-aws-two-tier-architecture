AWS Two-Tier Architecture
===

> 🌐 A demo web application on AWS, built by Terraform: a public HTTPS load balancer in front, two web servers in private subnets behind it.

## Contents

- [Architecture](#architecture)
- [Environments](#environments)
- [Documentation](#documentation)
- [Tech stack](#tech-stack)
- [Security and audit](#security-and-audit)
- [CI checks](#ci-checks)
- [Repository structure](#repository-structure)

---

## Architecture

![Two-tier architecture](docs/images/architecture.svg)

### In one sentence

> 🌐 The user reaches only the **load balancer** over HTTPS; 🟩 the **web servers** have no public IP and reach the Internet through one NAT gateway.

| | Component | What it is | Details |
|:-:|---|---|---|
| 🟦 | Network | VPC, 3 availability zones, public + private subnets, NAT gateway | [Services](environment/dev/README.md#services-and-toggles) |
| 🟦 | Load balancer | Application Load Balancer, HTTPS, owner IP only | [Security groups](environment/dev/README.md#security-groups) |
| 🟩 | Web servers | Auto Scaling group, 2 × Ubuntu + nginx | [Services](environment/dev/README.md#services-and-toggles) |
| 🟧 | DNS, certificate | `two-tier.dev.awsworkshop.org`, ACM certificate | [Access](environment/dev/README.md#access) |

---

## Environments

| | Environment | Where | Status | README |
|:-:|---|---|---|---|
| 🧪 | `dev` | AWS dev account, us-east-1 | ⚪ not deployed | [environment/dev](environment/dev/README.md) |

---

## Documentation

| | Document | What is in it |
|:-:|---|---|
| 🧪 | [environment/dev/README.md](environment/dev/README.md) | Deploy, access, cost, destroy, Terraform reference |
| 🗺️ | [docs/ROADMAP.md](docs/ROADMAP.md) | Tracker: tasks, bugs, owner decisions, security items |
| 📝 | [CHANGELOG.md](CHANGELOG.md) | Every change |
| 🤖 | [CLAUDE.md](CLAUDE.md) | Project rules, decisions, facts |

---

## Tech stack

| | Layer | Tool |
|:-:|---|---|
| 🟪 | Infrastructure | Terraform `>= 1.12.0`, AWS provider, own modules in Bitbucket |
| 🟩 | Servers | Ubuntu, nginx from user data |
| 💰 | Cost estimate | [Infracost](https://www.infracost.io/): `infracost breakdown --config-file=infracost.yml` |

---

## Security and audit

| | Rule | How |
|:-:|---|---|
| 🔒 | **No account IDs or secrets in git** | `backend.hcl`, `terraform.tfvars` are git-ignored, templates `*.example` |
| 🌐 | **One public entry** | Load balancer, HTTPS, owner IP only |
| 🔑 | **No AWS keys in CI** | GitHub signs in with OIDC; Bitbucket has no AWS access |
| ⚠️ | **Open items** | [docs/ROADMAP.md → Security](docs/ROADMAP.md#security) |

---

## CI checks

| | Pipeline | What it does |
|:-:|---|---|
| 🟦 | `bitbucket-pipelines.yml` | validate, fmt, TFLint, secrets scan, Trivy; Infracost on `master` / `develop` |
| ⬛ | `.github/workflows/main.yml` | AWS sign-in test, `init` without state, `validate` |

CI never deploys. The Bitbucket checks locally (read-only): `scripts/validate.sh`.

---

## Repository structure

| | Path | What it is |
|:-:|---|---|
| 🧪 | `environment/dev/` | Terraform of `dev` + its [README](environment/dev/README.md) |
| 📄 | `docs/` | [ROADMAP](docs/ROADMAP.md), `images/*.svg` |
| 🟨 | `scripts/validate.sh` | Local checks, same as Bitbucket CI |
| 💰 | `infracost.yml`, `infracost.yml.tmpl` | Infracost settings |
