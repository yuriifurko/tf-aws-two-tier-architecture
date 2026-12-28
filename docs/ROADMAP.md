# Roadmap

One tracker for the two-tier architecture: **component status, tasks, bugs, decisions waiting for the owner and security items**. The details of each change are in [CHANGELOG.md](../CHANGELOG.md); the rules and decisions are in [CLAUDE.md](../CLAUDE.md) (shared rules: `~/Documents/Cloud/CLAUDE.md`).

Updated: 2026-12-28

![Roadmap](images/roadmap.svg)

### In one sentence

> 🧩 Every component has **one status row**, every open piece of work **one row with an ID**: 🟦 **T** = task, 🔴 **B** = bug, 🟪 **Q** = decision for the owner, 🟧 **S** = security. ✅ When it is applied and verified, the row moves to [Done](#done).

## Contents

- [How to use this file](#how-to-use-this-file)
- [Components](#components)
- [Tasks](#tasks)
- [Bugs](#bugs)
- [Decisions waiting for the owner](#decisions-waiting-for-the-owner)
- [Security](#security)
- [Done](#done)

---

## How to use this file

| | Rule |
|:-:|---|
| 🆔 | **IDs never change and are never reused.** A new item takes the next free number of its type |
| 1️⃣ | **One item per working session**: change → lint → review → apply (owner) → verify → status here |
| 🧩 | **Components** row changes with every change of that component |
| ✅ | **Closing** an item: move the row to [Done](#done) with the date and the commit / tag, add the CHANGELOG entry |
| ✂️ | Rows hold **key words only**: what, where, next step |

**Status:** ⬜ open · 🔄 in progress · 🟡 code done, waiting for apply / release · ⏸️ blocked or postponed · ✅ done

**Priority:** 🔴 high (blocks the next step or is a risk) · 🟠 medium · 🟢 low

**Area:** 🟦 network, load balancer · 🟩 web servers · 🟧 DNS, certificate · 📄 docs / repository / CI

---

## Components

| | Component | Version | Status | Terraform | Next |
|:-:|---|---|:-:|---|---|
| 🟦 | VPC, 3 AZ, 1 NAT gateway | `v1.0.1` | ⚪ | `module.vpc` | — |
| 🟦 | Application Load Balancer | `v1.0.0` | ⚪ | `module.alb` | B-02, S-02 |
| 🟩 | Auto Scaling group, 2 × `t3a.micro` | `v1.0.0` | ⚪ | `module.ec2` | T-01, S-01 |
| 🟧 | Route53 record `two-tier` | `v1.0.0` | ⚪ | `module.route53` | — |
| 🟧 | ACM certificate | — | ⚪ | `certificate.tf` | B-02 |
| 📄 | CI: Bitbucket, GitHub | — | 🟡 | — | B-03, Q-02 |

**Component status:** ✅ running and verified · 🟡 code done / partial · ⚪ not deployed · ❌ broken

---

## Tasks

| ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Task | Area | Repository | Priority | Status | Next action |
|---|---|:-:|---|:-:|:-:|---|
| T-01 | **Ubuntu 20.04 → newer LTS**: standard support ended 2025-05 | 🟩 | this, `tf-aws-data-sources` | 🟠 | ⬜ | `ubuntu_22_04` output or newer module tag → plan |
| T-02 | **State locking**: `use_lockfile = true` in `backend.tf` | 📄 | this | 🟠 | ⬜ | Change → `init -reconfigure` → plan |
| T-03 | **Newer module tags**: ec2 `v1.2.0`, data `v2.0.1`, vpc `v1.0.3`, security group `v1.0.1` exist | 📄 | this | 🟢 | ⬜ | One module at a time → plan |
| T-04 | **`.terraform.lock.hcl` git-ignored**: provider hashes not pinned | 📄 | this | 🟢 | ⬜ | Remove from `.gitignore`, commit for linux + darwin |

---

## Bugs

| ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Bug | Where | Impact | Priority | Status | Fix |
|---|---|---|---|:-:|:-:|---|
| B-02 | **ACM certificate `*.dev.awsworkshop.info` expired**, ID hard-coded | `environment/dev/certificate.tf` | No valid HTTPS | 🟢 | ⏸️ | Code done 2026-12-28: own certificate, DNS validation, `plan` OK; verify at the first apply (project not deployed, owner) |
| B-03 | **GitHub job `validate` has no checkout**: fmt, Checkov, TFLint run on an empty folder, always green | `.github/workflows/main.yml` | False green | 🟠 | ⬜ | Add checkout, `.tflint.hcl` path, current action versions |
| B-04 | **ALB port 80 open, no listener on 80**: no redirect to HTTPS | `environment/dev/main.tf`, `tf-aws-load-balancer` | HTTP times out | 🟢 | ⬜ | Redirect listener in the module or drop the rule |

---

## Decisions waiting for the owner

| ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Decision | Blocks | Source | Status |
|---|---|---|---|:-:|
| Q-01 | **CloudFront + WAF**: in the old picture `images/arch.drawio.png`, not in the code. Build them or delete the picture | — | 2026-12-28 | ⬜ |
| Q-02 | **GitLab pipeline**: GitLab OIDC is off, AWS sign-in cannot work. Delete `.gitlab-ci.yml` or keep Checkov only | — | 2026-12-28 | ⬜ |
| Q-04 | **`pre-commit-config.yaml`**: not in git, wrong name (no leading dot), so pre-commit ignores it. Rename + commit or delete | — | 2026-12-28 | ⬜ |

---

## Security

| ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Item | Where | Priority | Status | Action |
|---|---|---|:-:|:-:|---|
| S-01 | **Web servers accept port 80 from `0.0.0.0/0`** (private subnets, so only from the VPC) | `module.frontent_security_group` | 🟠 | ⬜ | Source = ALB security group |
| S-02 | **Old TLS policy** `ELBSecurityPolicy-TLS-1-2-2017-01` | `module.alb` | 🟢 | ⬜ | TLS 1.3 policy |
| S-03 | **Owner IP read over plain HTTP** (`http://ipv4.icanhazip.com`) → ALB rule | `environment/dev/data.tf` | 🟠 | ⬜ | `https://` |
| S-04 | **CI key reads the whole Bitbucket project**, stored as a secret of a public GitHub repository | Bitbucket project access key | 🟠 | ⬜ | Access key only in the 6 module repositories |
| S-05 | **Account ID in the public git history** (force push 2026-12-28): not a secret, no access by itself | GitHub history | 🟢 | ⬜ | Owner: accept, or rewrite the history |

---

## Done

| ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Item | Date | Commit / tag |
|---|---|---|---|
| — | Repository follows the shared standard (`~/Documents/Cloud/CLAUDE.md`) | 2026-12-28 | `eb6469d` (v1.0.0) |
| B-01 | Zone `dev.awsworkshop.info` does not exist → `dev.awsworkshop.org`; `plan` passes (41 to add) | 2026-12-28 | `eb6469d` (v1.0.0) |
| Q-03 | Domain: `dev.awsworkshop.org` (owner), `.info` no longer used | 2026-12-28 | `eb6469d` (v1.0.0) |
| — | Module host `ssh.bitbucket.org`, GitHub pipeline green, 27 lost commits restored | 2026-12-28 | `4d6dfe6` |
