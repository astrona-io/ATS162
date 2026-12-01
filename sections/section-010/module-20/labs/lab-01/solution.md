# Pull And Change Values With yq — Solution

You solve this lab with four `yq` commands: one query and three edits. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the lab folder and print the file:

```sh
cd ~/probe-162-010-02-01
cat fleet.yaml
```

```text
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
```

## Step 2: list the enabled stations (check `enabled-list`)

Take every station, keep the enabled ones, and print their names. `yq` prints strings without quotes, and `>` writes the output into the file:

```sh
yq '.stations[] | select(.enabled) | .name' fleet.yaml > enabled.txt
cat enabled.txt
```

```text
harbor
summit
delta
```

## Step 3: change the bridge (check `bridge-edited`)

Select the bridge and set its channel. The left side of `=` selects an item, so it must be in parentheses. Write `15` without quotes, so it stays a number:

```sh
yq -i '(.stations[] | select(.name == "bridge") | .channel) = 15' fleet.yaml
```

Add `radar` to the end of its sensors with `+=`, again with parentheses:

```sh
yq -i '(.stations[] | select(.name == "bridge") | .sensors) += ["radar"]' fleet.yaml
yq '.stations[] | select(.name == "bridge")' fleet.yaml
```

```text
# The bridge moves to channel 15 next week
name: bridge
channel: 15
enabled: false
sensors: [camera, radar]
```

`yq` prints the comment that belongs to the item too.

## Step 4: remove the owner (check `owner-removed`)

```sh
yq -i 'del(.owner)' fleet.yaml
cat fleet.yaml
```

```text
# Fleet of the survey network
network: survey
stations:
  - name: harbor
    channel: 4
    enabled: true
    sensors: [camera]
  # The bridge moves to channel 15 next week
  - name: bridge
    channel: 15
    enabled: false
    sensors: [camera, radar]
  - name: summit
    channel: 21
    enabled: true
    sensors: [camera, sonar]
  - name: delta
    channel: 2
    enabled: true
    sensors: []
```

Both comments are still in place.

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

To undo your edits, run `astrona reset`; it builds the lab again from the start.

## Common pitfalls

> [!WARNING]
> - Without parentheses, `yq -i '.stations[] | select(.name == "bridge") | .channel = 15'` replaces the whole file with the bridge station. Run `astrona reset` and use parentheses.
> - `= "15"` writes the text `15`, not the number. The `bridge-edited` check wants a number.
> - `jq` or `yq -o json` print the names with quotes. The `enabled-list` check wants plain names.
