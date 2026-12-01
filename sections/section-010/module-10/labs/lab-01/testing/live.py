# The lab's own checks. check.py runs this file with wants(), load_yaml(),
# read(), as_student() and command() defined.
RELAY = WORKSPACE + '/relay.yaml'
EXPECTED = {
    'name': 'relay', 'enabled': True, 'port': 7070, 'retries': 5,
    'targets': ['outpost', 'bridge'], 'limits': {'cpu': '500m', 'memory': '256Mi'},
}
COMMENTS = ('Relay settings for the scout network', 'Limits for the relay container')


def same(left, right):
    """Equal data, where true is not 1 and 3 is not 3.0."""
    if isinstance(left, dict) and isinstance(right, dict):
        return left.keys() == right.keys() and all(same(left[key], right[key]) for key in left)
    if isinstance(left, list) and isinstance(right, list):
        return len(left) == len(right) and all(same(a, b) for a, b in zip(left, right))
    return type(left) is type(right) and left == right


if wants('lint-clean'):
    text = read(RELAY)
    assert 'yamllint' not in text, 'relay.yaml has a yamllint comment; fix the problems instead of disabling rules'
    result = as_student('yamllint', '-s', '-d', 'default', '-f', 'parsable', RELAY, success=False)
    problems = result.stdout.strip().splitlines()
    assert result.returncode == 0 and not problems, \
        'yamllint -s still reports problems, first: ' + (problems[0].split(':', 1)[-1].strip() if problems else 'exit code %d' % result.returncode)

if wants('data-kept'):
    data = load_yaml(RELAY)
    assert same(data, EXPECTED), 'relay.yaml does not hold the relay settings: enabled must be the boolean true, retries 5, and every other value unchanged'

if wants('comments-kept'):
    sums = str(DIRECTORY / 'start.sha256')
    result = command(['sudo', 'sh', '-c', 'cd "$1" && sha256sum -c --quiet "$2"', 'sh', WORKSPACE, sums], success=False)
    assert result.returncode != 0, 'relay.yaml is unchanged; fix it in place'
    comments = [line.strip() for line in read(RELAY).splitlines() if line.strip().startswith('#')]
    for comment in COMMENTS:
        assert any(comment in line for line in comments), 'relay.yaml lost the comment "' + comment + '"'
