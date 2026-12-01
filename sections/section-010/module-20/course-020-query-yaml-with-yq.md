# Query YAML With yq

`yq` is a query tool for YAML that uses the same filter language as `jq`. The filters from the last page work on the YAML file without change. This page shows where `yq` behaves differently and how it converts between YAML and JSON.

The playground has `yq` 4.54.3, the Go program by Mike Farah. Another program, a Python wrapper around `jq`, is also called `yq` and uses different options. Check with `yq --version` when a command from this page fails on another machine.

## The same filters on YAML

Move into the `probe` folder and print the YAML version of the stations:

```sh
cd ~/probe
cat stations.yaml
```

```text
# Stations of the scout network
network: scout
owner: Nova Reyes
stations:
  - name: outpost
    channel: 7
    enabled: true
    sensors: [camera]
  - name: bridge
    channel: 12
    enabled: false
    sensors: [camera, radar]
  - name: relay
    channel: 3
    enabled: true
    sensors: []
```

It holds the same data as `stations.json`. Run the filter from the last page:

```sh
yq '.stations[] | select(.enabled) | .name' stations.yaml
```

```text
outpost
relay
```

Two differences to `jq` show already. `yq` prints strings without quotes by default, so it needs no `-r`. And it prints its results as YAML. A single station comes back in the style of the file, including the flow-style list:

```sh
yq '.stations[1]' stations.yaml
```

```text
name: bridge
channel: 12
enabled: false
sensors: [camera, radar]
```

## More filters

A condition can compare text, and it can look inside a list. `.sensors[] == "radar"` is true for a station when one of its sensors is `radar`:

```sh
yq '.stations[] | select(.sensors[] == "radar") | .name' stations.yaml
```

```text
bridge
```

To read one value of one item, select the item, then step into it:

```sh
yq '.stations[] | select(.name == "bridge") | .channel' stations.yaml
```

```text
12
```

Collecting with `[...]` gives a YAML list:

```sh
yq '[.stations[] | select(.enabled) | .name]' stations.yaml
```

```text
- outpost
- relay
```

`keys` lists the keys of a mapping. Unlike `jq`, `yq` keeps the order of the file instead of sorting them:

```sh
yq keys stations.yaml
```

```text
- network
- owner
- stations
```

`tag` prints the type of a value, as a YAML tag. That is useful when a value looks like a number but might be text:

```sh
yq '.stations[0].channel | tag' stations.yaml
```

```text
!!int
```

## From YAML to JSON

`-o json` (output format) prints the result as JSON. Add `-I0` (indent 0) to print it on one line:

```sh
yq -o json '.stations[0]' stations.yaml
yq -o json -I0 '[.stations[] | select(.enabled) | .name]' stations.yaml
```

```text
{
  "name": "outpost",
  "channel": 7,
  "enabled": true,
  "sensors": [
    "camera"
  ]
}
["outpost","relay"]
```

`yq` reads JSON too, because every JSON file is also valid YAML 1.2. `yq -o json . stations.yaml > copy.json` writes a JSON copy of the whole file.

## Save a result

Each name is printed on its own line, so the shell can write them into a file with `>`:

```sh
yq '.stations[].name' stations.yaml > names.txt
cat names.txt
```

```text
outpost
bridge
relay
```

`>` creates the file, or empties it first when it exists. Remove the test file with `rm names.txt`.

## Why this matters for Cloud Native

Kubernetes manifests, Helm values files and Compose files are YAML. `yq` reads them without converting them first, so a script can check the image of every container in a manifest, or a pipeline can print the version from a values file, with one short command.

You now know how to run the same filters on YAML with `yq`, where it differs from `jq`, how to print the type of a value, and how to turn YAML into JSON.

## Common pitfalls

> [!WARNING]
> - The Python `yq` wrapper and the Go `yq` from this course share a name but not their options. Check with `yq --version`.
> - `yq` prints YAML, `jq` prints JSON. Add `-o json` when the next tool expects JSON.
> - `jq keys` sorts the keys; `yq keys` keeps the file order. Do not rely on the order when you compare the two.
> - `>` empties the file before the command runs. `yq '.network' stations.yaml > stations.yaml` reads an empty file, and the file then holds only `null`. The next page shows `-i` for changes in place.
