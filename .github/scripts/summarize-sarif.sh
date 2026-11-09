#!/usr/bin/env bash

set -euo pipefail

sarif_file="${1}"
target_file="${2}"
summary_file="$(mktemp --suffix='-summary.json')"

jq < "${sarif_file}" \
    '.runs.[].tool.driver.rules | map({ id: .id, description: .shortDescription.text, severity: .properties."security-severity" }) | sort_by(.severity) | reverse' \
    > "${summary_file}"

echo -e "# Trivy Scan Summary\n\n| ID | Severity | Description |\n| --- | --- | --- |" \
    >> "${target_file}"
jq -r < "${summary_file}" \
    '. | map("| " + .id + " | " + .severity + " | " + .description + " |") | .[]' \
    >> "${target_file}"

jq < "${summary_file}"
