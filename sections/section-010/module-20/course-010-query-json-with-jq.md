# Query JSON With jq

`jq` is a command-line program that reads JSON, applies a **filter** to it, and prints the result. A filter is a short expression that says which part of the data you want. This page builds filters step by step on the list of scout stations.

## The data

Move into the `probe` folder and print the JSON file with the simplest filter, `.`, which means "the whole input":

```sh
cd ~/probe
jq . stations.json
```

```text
{
  "network": "scout",
  "owner": "Nova Reyes",
  "stations": [
    {
      "name": "outpost",
      "channel": 7,
      "enabled": true,
      "sensors": [
        "camera"
      ]
    },
    {
      "name": "bridge",
      "channel": 12,
      "enabled": false,
      "sensors": [
        "camera",
        "radar"
      ]
    },
    {
      "name": "relay",
      "channel": 3,
      "enabled": true,
      "sensors": []
    }
  ]
}
```

The top level is a mapping (JSON calls it an object) with three keys. `stations` is a list (an array) of three mappings. Always put the filter in single quotes when it contains spaces, brackets or `|`, so the shell passes it to `jq` unchanged.

## Paths

A **path** walks into the data, one step at a time. `.network` is the value of the key `network`:

```sh
jq .network stations.json
```

```text
"scout"
```

`jq` prints JSON, so a string keeps its quotes. `-r` (raw output) prints the plain text instead, which is what you want in a script:

```sh
jq -r .network stations.json
```

```text
scout
```

Square brackets pick an item of a list by its position. Counting starts at `0`, so `.stations[0]` is the first station:

```sh
jq '.stations[0]' stations.json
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
```

Empty brackets, `[]`, take every item, one after the other. Add `.name` to get the name of each:

```sh
jq '.stations[].name' stations.json
```

```text
"outpost"
"bridge"
"relay"
```

A key that does not exist is not an error. `jq .missing stations.json` prints `null`, the JSON word for "no value". Check the spelling of a key when you see `null` where you expected data.

## The pipe and select

The **pipe** `|` inside a filter sends each result of the left side into the right side, just like `|` in the shell sends output from one command to the next. `select(condition)` keeps an item only when the condition is true. Together they filter a list:

```sh
jq -r '.stations[] | select(.enabled) | .name' stations.json
```

```text
outpost
relay
```

Read it from left to right: take every station, keep the ones whose `enabled` is true, print their name. A condition can also compare values with `==`, `!=`, `>`, `<`, `>=` and `<=`:

```sh
jq -r '.stations[] | select(.channel > 5) | .name' stations.json
```

```text
outpost
bridge
```

## Collect and count

Square brackets around a filter collect all its results into one list. `-c` prints the result on one line:

```sh
jq -c '[.stations[] | select(.enabled) | .name]' stations.json
```

```text
["outpost","relay"]
```

`length` counts the items of a list, the keys of a mapping, or the characters of a string:

```sh
jq '.stations | length' stations.json
```

```text
3
```

`keys` lists the keys of a mapping. `jq` sorts them alphabetically:

```sh
jq keys stations.json
```

```text
[
  "network",
  "owner",
  "stations"
]
```

## Why this matters for Cloud Native

Kubernetes, cloud providers and most web services answer in JSON. `kubectl get pods -o json`, for example, prints one big JSON document, and a filter such as `.items[].metadata.name` turns it into a list of names. `jq` filters like the ones on this page are how scripts pull exactly the value they need from that output.

You now know how to print values with paths, take every item with `[]`, filter with `|` and `select`, collect results with `[...]`, and count them with `length`.

## Common pitfalls

> [!WARNING]
> - Without quotes around the filter, the shell reads `[`, `]`, `|` and `>` itself. Put every filter in single quotes.
> - `jq` prints strings with quotes. Use `-r` when the output goes into a file or another command.
> - `.stations.name` asks a list for a key, and `jq` stops with `Cannot index array with string ("name")`. Use `.stations[].name` to step into each item.
> - Counting starts at `0`: `.stations[1]` is the second station.
