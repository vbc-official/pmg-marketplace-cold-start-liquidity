#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="270"
SKILL_SLUG="pmg-marketplace-cold-start-liquidity"
REPO_URL="https://github.com/vbc-official/pmg-marketplace-cold-start-liquidity.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Supply & Demand Sides" "Who provides value, who consumes it, and which side is scarcer or harder to retain."
  printf '  - %s: %s\n' "Transaction Type & Frequency" "Average order value (AOV), repeat frequency, and whether matching is geographic or global."
  printf '  - %s: %s\n' "Current Funnel & Liquidity Data" "Existing listings, search queries with zero results, match conversion rate, and time-to-first-transaction."
  printf '  - %s: %s\n' "Launch Constraints" "Available ops/marketing budget, trust/safety requirements, and target launch wedge."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Minimum Viable Wedge definition (geography/category/persona) and expansion gate criteria."
  printf '%s\n' "2. [ ] Supply-seeding and single-player utility playbook for the constrained side."
  printf '%s\n' "3. [ ] Liquidity dashboard spec tracking search-fill rate, time-to-match, and seller time-to-first-payout."
  printf '%s\n' "4. [ ] Trust, safety, and anti-disintermediation mechanism checklist."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
