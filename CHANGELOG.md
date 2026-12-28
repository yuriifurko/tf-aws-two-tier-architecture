# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html). Tags `vX.Y.Z` are set on the owner's request.

## [Unreleased]

### Removed
* Dependabot off (owner): no automated updates; `.github/dependabot.yml`.

## [1.1.0] - 2026-12-28

### Added
* Shared repository standard: `CLAUDE.md`, `CHANGELOG.md`, `docs/ROADMAP.md`, `environment/dev/README.md`, `scripts/validate.sh`, `.tflint.hcl`, diagrams in `docs/images/`.
* ACM certificate for `two-tier.dev.awsworkshop.org` with DNS validation; `environment/dev/certificate.tf` (B-02).

### Changed
* Terraform code moved from the root to `environment/dev/` (state empty, same state key).
* `instance_type` default `t3a.micro` (was `null`, value only in a local file).
* `bitbucket-pipelines.yml`: checks only (validate, fmt, TFLint, secrets, Trivy, Infracost), same as `scripts/validate.sh`.
* Paths `environment/dev` in `.github/workflows/main.yml`, `.github/dependabot.yml`, `infracost.yml`.
* Terraform 1.17.2 in CI (was 1.7.5 / 1.8.0).

### Removed
* Root `validate.sh` → `scripts/validate.sh`; `environment/*.tfvars` (variable blocks, no values).
* Bitbucket: AWS sign-in and deploy steps (Bitbucket OIDC is off in the management account).

### Fixed
* Modules load from `ssh.bitbucket.org`, the old host refuses SSH; `main.tf`, both pipelines.
* B-01: domain `dev.awsworkshop.org`, the old `.info` zone does not exist; `environment/dev/locals.tf`, `data.tf`.
* B-02: expired hard-coded certificate replaced; `environment/dev/main.tf`.

### Security
* Account ID out of the code: `backend.hcl` + `terraform.tfvars` (git-ignored), `*.example` templates.

## [1.0.0] - 2023-12-09

### Added
* First version (Bitbucket tag `v1.0.0`).
