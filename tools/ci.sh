#!/bin/sh
# espera a la última ejecución y enseña sus avisos
R=tolandiapanchi-art/bazarchino
SHA=$(git rev-parse HEAD)
for i in $(seq 1 55); do
  L=$(gh api "repos/$R/actions/runs?head_sha=$SHA" --jq '.workflow_runs[0] | [.id,.status,.conclusion] | @tsv')
  case "$L" in *completed*) break;; esac
  sleep 10
done
echo "$L"
ID=$(echo "$L" | cut -f1)
J=$(gh api repos/$R/actions/runs/$ID/jobs --jq '.jobs[0].id')
gh api "repos/$R/check-runs/$J/annotations?per_page=80" --jq '.[].message' | grep -v "deprecat" 
