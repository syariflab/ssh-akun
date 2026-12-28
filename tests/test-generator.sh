#!/usr/bin/env bash
set -Eeuo pipefail

script="scripts/generate-demo.sh"
tmp_summary="$(mktemp)"
trap 'rm -f "$tmp_summary"' EXIT

run_case() {
  local username="$1"
  local days="$2"
  local expected_status="$3"
  local actual_status=0

  USERNAME="$username" DAYS="$days" GITHUB_STEP_SUMMARY="$tmp_summary" bash "$script" >/dev/null 2>&1 || actual_status=$?

  if [[ "$expected_status" == "success" && "$actual_status" -ne 0 ]]; then
    printf 'FAIL: expected success for username=%s days=%s\n' "$username" "$days" >&2
    exit 1
  fi

  if [[ "$expected_status" == "failure" && "$actual_status" -eq 0 ]]; then
    printf 'FAIL: expected failure for username=%s days=%s\n' "$username" "$days" >&2
    exit 1
  fi
}

run_case "syarif123" "7" "success"
run_case "abc" "1" "success"
run_case "user_name9" "90" "success"
run_case "ABCD" "7" "failure"
run_case "ab" "7" "failure"
run_case "bad-name" "7" "failure"
run_case "syarif123" "0" "failure"
run_case "syarif123" "91" "failure"
run_case "syarif123" "seven" "failure"

printf 'All generator validation tests passed.\n'
