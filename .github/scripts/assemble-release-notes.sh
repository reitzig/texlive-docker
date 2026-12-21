#!/usr/bin/env bash

set -euo pipefail

image_tag_list="${1}"

# TODO: Include tag annotation?
# TODO: include some form of changelog?

echo -e "### Published images\n"
grep -ve ':latest$' "${image_tag_list}" | while IFS= read -r tag; do
    echo " - [${tag}](https://hub.docker.com/r/${tag%%:*})"
done
