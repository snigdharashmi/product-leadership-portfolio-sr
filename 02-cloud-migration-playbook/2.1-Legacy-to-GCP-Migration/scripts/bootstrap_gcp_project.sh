#!/usr/bin/env bash
set -euo pipefail
project=${1:?Supply existing project ID}
services=(compute container secretmanager bigquery monitoring aiplatform storage)
apis=()
for service in "${services[@]}"; do apis+=("$service.googleapis.com"); done
cmd=(gcloud services enable "${apis[@]}" --project="$project")
printf '%q ' "${cmd[@]}"
echo
if [[ ${2:-} == --enable ]]; then "${cmd[@]}"; fi
