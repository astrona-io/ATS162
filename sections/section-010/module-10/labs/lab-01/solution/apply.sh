#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-162-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/probe-162-010-01-01
# The learner fixes the file in nano; the result is the same file.
student_file "$workspace/relay.yaml" <<'FILE'
---
# Relay settings for the scout network
name: relay
enabled: true
port: 7070
targets:
  - outpost
  - bridge
# Limits for the relay container
limits:
  cpu: 500m
  memory: 256Mi
retries: 5
FILE
as_student sh -c "cd '$workspace' && yamllint -s relay.yaml"
