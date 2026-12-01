# The lab's own checks. check.py runs this file with wants(), load_yaml(),
# read(), exists() and command() defined.
FLEET = WORKSPACE + '/fleet.yaml'
ENABLED = WORKSPACE + '/enabled.txt'
STATIONS = [
    {'name': 'harbor', 'channel': 4, 'enabled': True, 'sensors': ['camera']},
    {'name': 'bridge', 'channel': 15, 'enabled': False, 'sensors': ['camera', 'radar']},
    {'name': 'summit', 'channel': 21, 'enabled': True, 'sensors': ['camera', 'sonar']},
    {'name': 'delta', 'channel': 2, 'enabled': True, 'sensors': []},
]
COMMENTS = ('Fleet of the survey network', 'The bridge moves to channel 15 next week')


def same(left, right):
    """Equal data, where true is not 1 and 15 is not "15"."""
    if isinstance(left, dict) and isinstance(right, dict):
        return left.keys() == right.keys() and all(same(left[key], right[key]) for key in left)
    if isinstance(left, list) and isinstance(right, list):
        return len(left) == len(right) and all(same(a, b) for a, b in zip(left, right))
    return type(left) is type(right) and left == right


def fleet():
    data = load_yaml(FLEET)
    assert isinstance(data, dict) and isinstance(data.get('stations'), list), \
        'fleet.yaml no longer holds the network and its stations; build the lab again with astrona reset'
    return data


def comments_kept():
    text = read(FLEET)
    for comment in COMMENTS:
        assert '# ' + comment in text, 'fleet.yaml lost the comment "' + comment + '"'


if wants('enabled-list'):
    assert exists(ENABLED), 'enabled.txt does not exist in ' + WORKSPACE
    lines = read(ENABLED).splitlines()
    assert lines == ['harbor', 'summit', 'delta'], \
        'enabled.txt must hold harbor, summit and delta, one per line without quotes; it holds ' + repr(lines)

if wants('bridge-edited'):
    bridges = [item for item in fleet()['stations'] if isinstance(item, dict) and item.get('name') == 'bridge']
    assert len(bridges) == 1, 'fleet.yaml must have exactly one bridge station'
    bridge = bridges[0]
    assert same(bridge.get('channel'), 15), 'the bridge channel must be the number 15, it is ' + repr(bridge.get('channel'))
    assert same(bridge.get('sensors'), ['camera', 'radar']), 'the bridge sensors must be camera and radar, they are ' + repr(bridge.get('sensors'))
    assert same(bridge, STATIONS[1]), 'the bridge station has other changes; only channel and sensors change'
    comments_kept()

if wants('owner-removed'):
    data = fleet()
    assert 'owner' not in data, 'fleet.yaml still has the owner key'
    assert list(data) == ['network', 'stations'] and same(data['network'], 'survey'), \
        'fleet.yaml must keep network and stations, in that order'
    others = [item for item in data['stations'] if not (isinstance(item, dict) and item.get('name') == 'bridge')]
    assert same(others, [STATIONS[0], STATIONS[2], STATIONS[3]]), 'the other stations changed; only the bridge changes'
    comments_kept()
