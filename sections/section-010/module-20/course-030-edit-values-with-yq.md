# Edit Values With yq

Reading values is half the work. Scripts and pipelines also change files: a new image version, one more sensor, a setting removed. `yq` changes YAML with the same filter language, and keeps the comments and the style of the file. This page edits the stations file step by step.

## Assign a value

The `=` operator sets the value at a path. Without any option, `yq` prints the changed data and leaves the file alone:

```sh
cd ~/probe
yq '.owner = "Kai Okafor"' stations.yaml | head -3
head -3 stations.yaml
```

```text
# Stations of the scout network
network: scout
owner: Kai Okafor
# Stations of the scout network
network: scout
owner: Nova Reyes
```

The first three lines come from `yq`, the next three from the file, which still has the old owner. That is a safe way to try a change. `-i` (in place) writes the change into the file:

```sh
yq -i '.owner = "Kai Okafor"' stations.yaml
head -3 stations.yaml
```

```text
# Stations of the scout network
network: scout
owner: Kai Okafor
```

`yq -i` prints nothing. The comment on the first line is still there: `yq` keeps comments when it writes a file.

## Types follow the value you write

Quotes decide the type of the new value, just like in a YAML file. `"15"` is a string and `15` is a number:

```sh
yq -i '.stations[0].channel = "15"' stations.yaml
yq '.stations[0].channel | tag' stations.yaml
yq -i '.stations[0].channel = 15' stations.yaml
yq '.stations[0].channel | tag' stations.yaml
```

```text
!!str
!!int
```

A channel is a number, so the second command is the right one. Set it back with `yq -i '.stations[0].channel = 7' stations.yaml`.

## Change a selected item

To change one station, you select it first. The left side of `=` is then a whole filter, and it must be in parentheses:

```sh
yq -i '(.stations[] | select(.name == "bridge") | .enabled) = true' stations.yaml
yq '.stations[1]' stations.yaml
```

```text
name: bridge
channel: 12
enabled: true
sensors: [camera, radar]
```

The parentheses matter. Without them, `yq` reads the filter as "take the bridge station, and in it set `enabled`", and the result of the whole filter is only the bridge mapping. With `-i`, that result replaces the file. Try it on a copy:

```sh
cp stations.yaml test.yaml
yq -i '.stations[] | select(.name == "bridge") | .enabled = false' test.yaml
cat test.yaml
```

```text
name: bridge
channel: 12
enabled: false
sensors: [camera, radar]
```

The network, the owner, the comment and the other stations are gone. Remove the copy with `rm test.yaml`, and always run a change without `-i` first.

## Add and delete

`+=` adds items to the end of a list:

```sh
yq -i '.stations[0].sensors += ["radar"]' stations.yaml
yq '.stations[0].sensors' stations.yaml
```

```text
[camera, radar]
```

The list keeps its flow style. `del(...)` removes the keys or items its filter returns. It can delete a key, or every item that matches a `select`:

```sh
yq -i 'del(.owner)' stations.yaml
yq -i 'del(.stations[] | select(.name == "relay"))' stations.yaml
cat stations.yaml
```

```text
# Stations of the scout network
network: scout
stations:
  - name: outpost
    channel: 7
    enabled: true
    sensors: [camera, radar]
  - name: bridge
    channel: 12
    enabled: true
    sensors: [camera, radar]
```

The owner and the relay station are gone; everything else is unchanged.

## Editing JSON with jq

`jq` uses the same `=`, `+=` and `del`, but it has no `-i`. It always prints the result, so you write it to a new file and then replace the old one:

```sh
jq '.network = "survey"' stations.json > new.json
mv new.json stations.json
```

Never send the output straight back into the file you read with `> stations.json`: the shell empties the file before `jq` reads it.

## Why this matters for Cloud Native

Pipelines change YAML all the time: a new image tag after a build, a different number of replicas per environment, a feature switch for one cluster. `yq -i` makes these changes in one line, keeps the comments that explain the settings, and leaves the rest of the file untouched, so a review shows only the line that changed.

You now know how to set values with `=`, choose their type, change a selected item with parentheses, add with `+=`, delete with `del`, and save the change with `-i`.

## Common pitfalls

> [!WARNING]
> - Without parentheses around `.stations[] | select(...) | .key`, `yq -i` replaces the whole file with the selected item. Run the command without `-i` first and read the output.
> - `= "15"` writes a string, `= 15` a number. Check with `| tag` when a tool expects a number.
> - `jq` has no `-i`. Write to a new file and `mv` it.
> - `+=` with a list works only on a list. On a string, `yq` stops with `Error: !!seq () cannot be added to a !!str (owner)`. Check the type of the target with `| tag` first.
