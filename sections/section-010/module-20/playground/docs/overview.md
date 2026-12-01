# Guided Practice: Querying YAML And JSON

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with `jq` 1.8.2, `yq` 4.54.3 and `yamllint` 1.38.0. You are logged in as the user `student`. Your home folder holds one folder, `probe`, with two files that hold the same data:

- `stations.yaml`, the stations of the scout network in YAML, with a comment;
- `stations.json`, the same stations in JSON.

The terminal starts in another folder, so move into `probe` first:

```sh
cd ~/probe
```

## Things to try

1. Print the names of all stations with `jq -r '.stations[].name' stations.json` and with `yq '.stations[].name' stations.yaml`.
2. Keep only the enabled stations with `select(.enabled)`, then only the stations with a channel above 5.
3. Compare `jq keys stations.json` with `yq keys stations.yaml`.
4. Change a value with `yq`, first without `-i`, then with it, and check that the comment stays.
5. Try a change without parentheses on a copy of the file, and look at what is left.

## Clean up

Nothing here touches anything outside the `probe` folder. To start over, end the playground and start it again. The playground is removed when you finish the module.
