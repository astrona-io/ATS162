# Guided Practice: Linting YAML

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with `yamllint` 1.38.0, `yq` 4.54.3 and `jq` 1.8.2. You are logged in as the user `student`. Your home folder holds one folder, `probe`, with one file:

- `probe.yaml`, the settings of the probe service. It parses, but `yamllint` reports five problems, one of them a space you cannot see at the end of line 4.

The terminal starts in another folder, so move into `probe` first:

```sh
cd ~/probe
```

## Things to try

1. Run `yamllint probe.yaml`, then `echo $?`, and match each line of the report to the file.
2. Show the hidden space with `cat -A probe.yaml`.
3. Fix the file in `nano` until only the long line is left.
4. Run `yamllint -d relaxed probe.yaml`, then write a `.yamllint` file that allows 100 characters.
5. Compare how `yq` and PyYAML (`/opt/yaml-tools/bin/python3`) read `debug: no`.

## Clean up

Nothing here touches anything outside the `probe` folder. To start over, end the playground and start it again. The playground is removed when you finish the module.
