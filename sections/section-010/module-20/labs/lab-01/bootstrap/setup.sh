#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Installs the pinned YAML tools and builds the starting state as student.
set -euo pipefail
lab="ats-162-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
install_yaml_tools
workspace=/home/student/probe-162-010-02-01
sudo rm -rf "$workspace"
student_file "$workspace/fleet.yaml" <<'FILE'
# Fleet of the survey network
network: survey
owner: Mira Tanaka
stations:
  - name: harbor
    channel: 4
    enabled: true
    sensors: [camera]
  # The bridge moves to channel 15 next week
  - name: bridge
    channel: 9
    enabled: false
    sensors: [camera]
  - name: summit
    channel: 21
    enabled: true
    sensors: [camera, sonar]
  - name: delta
    channel: 2
    enabled: true
    sensors: []
FILE
