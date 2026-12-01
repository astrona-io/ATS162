#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Installs the pinned YAML tools and builds the starting state as student.
# Everything works offline: check-jsonschema reads the local schema files.
set -euo pipefail
lab="ats-162-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
install_yaml_tools
workspace=/home/student/probe-162-010-03-01
sudo rm -rf "$workspace"
student_file "$workspace/relay.schema.json" <<'FILE'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "Relay settings",
  "type": "object",
  "required": ["name", "port", "enabled"],
  "additionalProperties": false,
  "properties": {
    "name": {"type": "string"},
    "port": {"type": "integer", "minimum": 1, "maximum": 65535},
    "enabled": {"type": "boolean"},
    "retries": {"type": "integer", "minimum": 0},
    "targets": {
      "type": "array",
      "items": {"type": "string"}
    }
  }
}
FILE
student_file "$workspace/scout.schema.json" <<'FILE'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "Scout settings",
  "type": "object",
  "required": ["name", "version", "sensors"],
  "additionalProperties": false,
  "properties": {
    "name": {"type": "string"},
    "version": {"type": "string"},
    "sensors": {
      "type": "array",
      "minItems": 1,
      "items": {"type": "string"}
    },
    "interval": {"type": "integer", "minimum": 1}
  }
}
FILE
student_file "$workspace/relay.yaml" <<'FILE'
# Relay settings for the survey network
name: relay
port: "8080"
enabled: yes
retires: 3
targets:
  - harbor
  - summit
FILE
student_file "$workspace/scout.yaml" <<'FILE'
# Scout settings
name: scout
version: 2.10
sensors: camera
interval: 30
FILE
# The graders validate against these copies, so an edited schema cannot
# make a file pass, and compare the workspace schemas with their checksums.
sudo cp "$workspace/relay.schema.json" "$workspace/scout.schema.json" /opt/astrona-lab/testing/
sudo chmod 0644 /opt/astrona-lab/testing/relay.schema.json /opt/astrona-lab/testing/scout.schema.json
as_student sh -c "cd '$workspace' && sha256sum relay.schema.json scout.schema.json" | sudo tee /opt/astrona-lab/testing/schemas.sha256 >/dev/null
