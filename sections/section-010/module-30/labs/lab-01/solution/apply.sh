#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-162-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/probe-162-010-03-01
# The learner fixes both files in nano; the results are these files.
student_file "$workspace/relay.yaml" <<'FILE'
# Relay settings for the survey network
name: relay
port: 8080
enabled: true
retries: 3
targets:
  - harbor
  - summit
FILE
student_file "$workspace/scout.yaml" <<'FILE'
# Scout settings
name: scout
version: "2.10"
sensors:
  - camera
interval: 30
FILE
as_student sh -c "cd '$workspace' && check-jsonschema --schemafile relay.schema.json relay.yaml && check-jsonschema --schemafile scout.schema.json scout.yaml"
