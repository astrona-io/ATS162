#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Installs the pinned YAML tools and builds the starting state as student.
set -euo pipefail
lab="ats-162-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
install_yaml_tools
workspace=/home/student/probe-162-010-01-01
sudo rm -rf "$workspace"
# The file parses but breaks seven yamllint rules. $(...) drops the final
# newline on purpose: the new-line-at-end-of-file rule is one of them.
printf '%s' "$(cat <<'FILE'
# Relay settings for the scout network
name:  relay
enabled: yes
port: 7070   
retries: 3
targets:
- outpost
- bridge
#Limits for the relay container
limits:
  cpu: 500m
  memory: 256Mi
retries: 5
FILE
)" | student_file "$workspace/relay.yaml"
# The comments-kept grader compares the file with this checksum.
as_student sh -c "cd '$workspace' && sha256sum relay.yaml" | sudo tee /opt/astrona-lab/testing/start.sha256 >/dev/null
