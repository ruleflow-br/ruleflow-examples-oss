#!/usr/bin/env bash
# Verify a vertical demo project against a running RuleFlow engine.
#
#   RULEFLOW_ENGINE_URL=http://localhost:8090 ./scripts/verify.sh [project.json]
#
# Defaults to loan-approval. Validates the project, runs every decision's
# embedded tests, and compiles each workflow to ASL. Exits non-zero on any
# failure.
set -euo pipefail

ENGINE="${RULEFLOW_ENGINE_URL:-http://localhost:8090}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
P="${1:-$ROOT/loan-approval/project.json}"

command -v jq >/dev/null || { echo "jq is required"; exit 1; }
jq empty "$P"
echo "project: $P"

post() { curl -sf -m 15 -X POST "$ENGINE/$1" -H 'content-type: application/json' --data-binary @-; }

echo "== validate =="
errors=$(post v1/validate < "$P" | jq '.errors | length')
[ "$errors" = "0" ] || { echo "validation failed: $errors error(s)"; exit 1; }
echo "ok (0 errors)"

count=$(jq '.decisions | length' "$P")
for i in $(seq 0 $((count - 1))); do
  name=$(jq -r ".decisions[$i].id" "$P")
  echo "== tests: $name =="
  result=$(jq ".decisions[$i]" "$P" | post v1/decision-tests)
  echo "$result" | jq -r '.cases[] | (if .passed then "PASS " else "FAIL " end) + .name'
  echo "$result" | jq -e '.cases | all(.passed)' >/dev/null || { echo "tests failed"; exit 1; }
done

wfcount=$(jq '.workflows | length' "$P")
for i in $(seq 0 $((wfcount - 1))); do
  name=$(jq -r ".workflows[$i].id" "$P")
  echo "== compile workflow: $name =="
  asl=$(jq ".workflows[$i]" "$P" | post v1/compile-workflow)
  echo "$asl" | jq -e '.StartAt' >/dev/null || { echo "compile failed"; exit 1; }
  # RFC 0005 result-merge: decision tasks namespace their output under
  # $.decisions.<step> so decisions chain instead of clobbering state.
  dmerge=$(echo "$asl" | jq '[.States[]? | select((.ResultPath? // "") | startswith("$.decisions."))] | length')
  [ "$dmerge" -ge 1 ] || { echo "expected decision tasks to carry a \$.decisions ResultPath"; exit 1; }
  echo "ok (compiles to ASL; $dmerge decision task(s) with result-merge)"
done

echo "all checks passed"
