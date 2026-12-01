#!/usr/bin/env bash
# Checks that the example files and the YAML tools are in place. Grades nothing.
set -euo pipefail
sudo test -e /home/student/probe/stations.yaml
sudo test -e /home/student/probe/stations.json
command -v jq yq >/dev/null
