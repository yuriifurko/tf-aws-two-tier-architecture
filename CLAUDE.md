# CLAUDE.md — tf-aws-two-tier-architecture

Shared rules: `~/Documents/Cloud/CLAUDE.md` (working agreement, session flow, standard files, checklist, documentation style guide). This file adds only what is specific to this repository.

Demo of a two-tier web application on AWS: public load balancer, web servers in private subnets. One environment, `environment/dev`. Docs to look in (only the parts the task needs): `README.md`, `docs/ROADMAP.md`, `environment/dev/README.md`, `## [Unreleased]` of `CHANGELOG.md`.

## Project rules

* **The GitHub repository is public**: no account IDs, no real IPs, no secrets in code, docs or commits. Account ID only in `backend.hcl` and `terraform.tfvars` (git-ignored).
* **Two remotes with the same `master`**: `origin` (Bitbucket) and `github`. Push to both; never force push (2026-12-28: a force push removed 27 commits on GitHub, restored by a merge).

## Repository map

| Path | What it is |
|---|---|
| `README.md` | Short project overview |
| `environment/dev/` | Terraform of `dev` + its README (deploy, access, cost, destroy) |
| `docs/ROADMAP.md` | Tracker: components, tasks, bugs, decisions, security |
| `docs/images/*.svg` | Hand-written diagrams |
| `images/arch.drawio.png` | Old target picture (CloudFront, WAF: not in the code, Q-01) |
| `scripts/validate.sh` | Local checks, same as Bitbucket CI |
| `bitbucket-pipelines.yml` | CI: checks only |
| `.github/workflows/main.yml` | GitHub: AWS sign-in test (OIDC) + validate |
| `.gitlab-ci.yml` | Old GitLab pipeline (Q-02) |

Related repositories (Bitbucket): `tf-aws-data-sources`, `tf-aws-vpc-network`, `tf-aws-load-balancer`, `tf-aws-security-group`, `tf-aws-ec2-service`, `tf-aws-route53-records`; OIDC roles: `tf-aws-multi-accounts-infrastructure`.

## Decision log

| Date | Decision |
|---|---|
| 2026-12-28 | Repository follows the shared standard; code in `environment/dev/` |
| 2026-12-28 | CI key for modules: access key of the Bitbucket **project**, read-only, secret `PRIVATE_SSH_KEY` on GitHub |
| 2026-12-28 | Domain `dev.awsworkshop.org`; `dev.awsworkshop.info` is no longer used |
| 2026-12-28 | The project is **not deployed**: code and CI checks only |
| 2026-12-28 | Dependabot off: provider and module versions are updated by hand |

## Facts that must not be lost

* Modules load only from `ssh.bitbucket.org`; CI needs its host key in `known_hosts` and a key with access to all 6 module repositories.
* `local`, `random` and `tls` are pinned in `providers.tf` for the modules, the root does not use them.
* The GitHub OIDC role in the management account may only switch to the `terraform-execution*` roles in dev.

## Colour code

Status colours (✅ ❌ ⚠️, neutral) are shared. Areas of this project:

| Icon | Area | SVG colour |
|:-:|---|---|
| 🟦 | Network, load balancer | `#0277bd` |
| 🟩 | Web servers | `#00796b` |
| 🟧 | DNS, certificate | `#e65100` |
| 📄 | Docs, repository, CI | neutral |

Diagrams: `docs/images/architecture.svg` (README), `docs/images/deployment-flow.svg` (`environment/dev/README.md`), `docs/images/roadmap.svg` (ROADMAP).

## Service status

Nothing is deployed (state: 0 resources, 2026-12-28). Component status: [`docs/ROADMAP.md`](docs/ROADMAP.md#components).

## Open items

The tracked list with IDs, priority and status is [`docs/ROADMAP.md`](docs/ROADMAP.md).
