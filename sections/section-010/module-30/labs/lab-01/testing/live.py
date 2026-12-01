# The lab's own checks. check.py runs this file with wants(), load_yaml(),
# read(), as_student() and command() defined. The schemas come from the
# copies setup.sh saved next to this file, never from the workspace.
RELAY = {'name': 'relay', 'port': 8080, 'enabled': True, 'retries': 3, 'targets': ['harbor', 'summit']}
SCOUT = {'name': 'scout', 'version': '2.10', 'sensors': ['camera'], 'interval': 30}


def same(left, right):
    """Equal data, where true is not 1 and "2.10" is not 2.1."""
    if isinstance(left, dict) and isinstance(right, dict):
        return left.keys() == right.keys() and all(same(left[key], right[key]) for key in left)
    if isinstance(left, list) and isinstance(right, list):
        return len(left) == len(right) and all(same(a, b) for a, b in zip(left, right))
    return type(left) is type(right) and left == right


def schema_errors(name):
    """The error lines of check-jsonschema for <name>.yaml, empty when valid."""
    result = as_student('check-jsonschema', '--schemafile', str(DIRECTORY / (name + '.schema.json')),
                        WORKSPACE + '/' + name + '.yaml', success=False)
    if result.returncode == 0:
        return []
    lines = [line.strip() for line in (result.stdout + result.stderr).splitlines() if '::' in line]
    return lines or ['check-jsonschema failed: ' + (result.stdout + result.stderr).strip()[:200]]


def valid(name, expected):
    errors = schema_errors(name)
    assert not errors, name + '.yaml does not pass its schema, first error: ' + errors[0].split('::', 1)[-1]
    data = load_yaml(WORKSPACE + '/' + name + '.yaml')
    assert same(data, expected), name + '.yaml passes its schema but its values changed; keep every setting the task names'


if wants('relay-valid'):
    valid('relay', RELAY)

if wants('scout-valid'):
    valid('scout', SCOUT)

if wants('schemas-kept'):
    for name in ('relay', 'scout'):
        assert not schema_errors(name), name + '.yaml does not pass its schema yet'
    sums = str(DIRECTORY / 'schemas.sha256')
    result = command(['sudo', 'sh', '-c', 'cd "$1" && sha256sum -c --quiet "$2"', 'sh', WORKSPACE, sums], success=False)
    assert result.returncode == 0, 'a schema file changed; fix the data files, not the schemas'
