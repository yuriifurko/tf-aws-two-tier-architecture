#!/usr/bin/env bash
# Local checks, the same as bitbucket-pipelines.yml: fmt, validate, TFLint, Trivy.
# Read-only: changes no file, no state and no AWS resource. Run from anywhere:
#   scripts/validate.sh
# The README terraform-docs block is NOT generated here (terraform-docs writes files):
#   terraform-docs markdown table --output-file README.md environment/dev
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ENV_DIR="environment/dev"
cd "$ROOT" || exit 1

failed=()

run() {
  local name="$1"; shift
  echo -e "\n==> ${name}"
  if "$@"; then
    echo "    OK"
  else
    echo "    FAILED"
    failed+=("$name")
  fi
}

skip() {
  echo -e "\n==> $1\n    SKIPPED: $2"
}

# --- Terraform ---
run "terraform fmt" terraform fmt -recursive -check -diff

if [ ! -d "${ENV_DIR}/.terraform/modules" ]; then
  # -backend=false: no S3 state and no AWS credentials needed for validate
  run "terraform init (no backend)" terraform -chdir="$ENV_DIR" init -backend=false -input=false
fi
run "terraform validate" terraform -chdir="$ENV_DIR" validate

if command -v tflint >/dev/null 2>&1; then
  run "tflint" tflint --chdir="$ENV_DIR" --config "${ROOT}/.tflint.hcl"
else
  skip "tflint" "not installed"
fi

# --- Security ---
if command -v trivy >/dev/null 2>&1; then
  # Skipped: downloaded modules
  run "trivy secrets" trivy fs --scanners secret --exit-code 1 --quiet \
    --skip-dirs "${ENV_DIR}/.terraform" --skip-dirs .claude .
  # Misconfigurations including the downloaded modules: CRITICAL fails
  run "trivy config (CRITICAL)" trivy config --severity CRITICAL --exit-code 1 --quiet "$ENV_DIR"
else
  skip "trivy" "not installed"
fi

echo
if [ "${#failed[@]}" -gt 0 ]; then
  echo "FAILED: ${failed[*]}"
  exit 1
fi
echo "All checks passed"
