#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-162-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/probe-162-010-02-01
as_student sh -c "cd '$workspace' && yq '.stations[] | select(.enabled) | .name' fleet.yaml > enabled.txt"
as_student sh -c "cd '$workspace' && yq -i '(.stations[] | select(.name == \"bridge\") | .channel) = 15' fleet.yaml"
as_student sh -c "cd '$workspace' && yq -i '(.stations[] | select(.name == \"bridge\") | .sensors) += [\"radar\"]' fleet.yaml"
as_student sh -c "cd '$workspace' && yq -i 'del(.owner)' fleet.yaml"
