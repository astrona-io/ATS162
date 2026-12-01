#!/usr/bin/env bash
# Checks that the example files and the YAML tools are in place. Grades nothing.
set -euo pipefail
sudo test -e /home/student/probe/relay.schema.json
sudo test -e /home/student/probe/relay.yaml
sudo test -e /home/student/probe/broken.yaml
sudo test -e /home/student/probe/extra.yaml
sudo test -e /home/student/probe/deployment.yaml
command -v jq yq >/dev/null
