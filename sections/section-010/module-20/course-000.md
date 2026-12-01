# Querying YAML And JSON

Opening a file in an editor works when you need one value from a small file. It does not work when a script needs the names of all enabled stations, or when a pipeline must change one setting in fifty files. Query tools read the data, pick the parts you ask for, and can change values without touching the rest of the file.

This module uses two of them: `jq` for JSON and `yq` for YAML. Both use almost the same expression language, so what you learn for one works in the other.

## What you will learn

After this module, you can:

- print a single value, an item of a list and every item of a list with a path such as `.stations[0].name`;
- connect steps with the pipe `|` and keep only matching items with `select`;
- use `jq -r` to print text without quotes, and explain why `yq` prints text without quotes by default;
- collect results into a list with `[...]`, count them with `length`, and turn YAML into JSON with `yq -o json`;
- change, add and delete values with `yq`, and save the change in place with `-i`;
- explain why a change that selects items needs parentheses around the left side;
- keep comments and types intact when you edit a file with `yq`.

## How the module is laid out

**Query JSON With jq** introduces paths, the pipe and `select` on a JSON file. **Query YAML With yq** runs the same expressions on the YAML version of that file. **Edit Values With yq** changes the file, and a graded lab follows it.

## Before you start

You need a terminal and the basics of YAML and JSON: mappings, lists, strings, numbers and booleans, and how YAML marks nesting with spaces. You also need the commands `cd`, `cat` and `nano`, and you should know that `>` sends the output of a command into a file.

## Your playground

Your playground is a small Ubuntu virtual machine with `jq` 1.8.2, `yq` 4.54.3 and `yamllint` 1.38.0 installed. Your home folder holds one folder, `probe`, with the stations of the scout network twice: as YAML in `stations.yaml`, and as JSON in `stations.json`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
