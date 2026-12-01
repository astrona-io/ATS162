# Validate With check-jsonschema

`check-jsonschema` is a command-line validator. It reads a schema and one or more JSON or YAML files, and reports every rule the data breaks. It reads YAML with YAML 1.2 rules, the same way `yq` does. This page runs it on a good file and two broken ones, and then shows how editors use the same schema.

## A valid file

Move into the `probe` folder. `--schemafile` names the schema, and the files to check follow:

```sh
cd ~/probe
check-jsonschema --schemafile relay.schema.json relay.yaml
echo $?
```

```text
ok -- validation done
0
```

The file follows every rule, and the exit code is `0`.

## Reading the errors

`broken.yaml` holds the relay settings with four mistakes:

```sh
cat broken.yaml
check-jsonschema --schemafile relay.schema.json broken.yaml
echo $?
```

```text
# Settings for the relay service, with mistakes
name: relay
port: "7070"
mode: fast
debug: no
targets: outpost
Schema validation errors were encountered.
  broken.yaml::$.port: '7070' is not of type 'integer'
  broken.yaml::$.mode: 'fast' is not one of ['active', 'standby']
  broken.yaml::$.debug: 'no' is not of type 'boolean'
  broken.yaml::$.targets: 'outpost' is not of type 'array'
1
```

Each error line has the file name, `::`, a **path** to the value and a message. The path starts with `$`, which means the whole document, and walks into it like a `yq` filter: `$.port` is the key `port`, and `$.stations[0]` would be the first item of `stations`. The exit code is `1`.

Each error has a YAML cause:

- `port: "7070"` has quotes, so the value is a string. Remove the quotes: `port: 7070`.
- `mode: fast` is not in the `enum`. Use `active` or `standby`.
- `debug: no` is the text `no` under YAML 1.2. A YAML 1.1 tool would read `false`, but `check-jsonschema` follows YAML 1.2. Write `debug: false`.
- `targets: outpost` is a single string. A list with one item is written `targets: [outpost]`, or as a block with `- outpost`.

## Missing and extra keys

`extra.yaml` shows the errors that `required`, `additionalProperties` and `maximum` produce:

```sh
cat extra.yaml
check-jsonschema --schemafile relay.schema.json extra.yaml
```

```text
name: relay
port: 70000
retires: 3
Schema validation errors were encountered.
  extra.yaml::$: 'mode' is a required property
  extra.yaml::$: Additional properties are not allowed ('retires' was unexpected)
  extra.yaml::$.port: 70000 is greater than the maximum of 65535
```

The first two errors belong to the whole mapping, so their path is just `$`. `retires` is a typo for `retries`, a key this schema does not know at all. Without `additionalProperties: false`, the typo would pass in silence.

## More options

- Several files: `check-jsonschema --schemafile relay.schema.json relay.yaml broken.yaml` checks both and exits with `1` when any of them fails.
- Check the schema itself: `check-jsonschema --check-metaschema relay.schema.json` validates the schema against the rules of JSON Schema, and prints `ok -- validation done` when it is well written.
- Output for programs: `-o json` prints the result as JSON, with one entry per error.
- Built-in schemas: `check-jsonschema` ships with schemas for common files, for example `--builtin-schema vendor.compose-spec compose.yaml` for a Compose file or `--builtin-schema vendor.github-workflows` for a GitHub Actions workflow. They work without the network.

## Schemas in your editor

Editors use the same schemas to check while you type. Visual Studio Code, Neovim, Emacs and other editors talk to the **YAML language server**, a helper program from Red Hat that underlines values a schema does not allow and suggests the keys it knows. It finds the schema in one of three ways:

- a comment at the top of the file that names the schema, for example `# yaml-language-server: $schema=./relay.schema.json`;
- a setting in the editor that maps file names to schemas;
- the **SchemaStore** catalog, a public list of schemas for well-known files such as Compose files, GitHub Actions workflows and many tool configurations.

The comment is an ordinary YAML comment, so it changes nothing for other tools. The editor and `check-jsonschema` then use the same rules.

## Why this matters for cloud native

A pipeline that runs `check-jsonschema` stops a settings file with a wrong type before it reaches a running service, where the same mistake might only show up as a crash at start. With the built-in schemas, the same step also checks Compose files and pipeline files. Editor support catches most of these mistakes even earlier, while the file is written.

You now know how to validate YAML against a schema with `check-jsonschema`, read each error by its path, fix the errors that come from YAML types, and connect a schema to your editor.

## Common pitfalls

> [!WARNING]
> - `"7070"` with quotes is a string. A schema that wants an `integer` rejects it.
> - `check-jsonschema` reads YAML 1.2: `yes`, `no`, `on` and `off` are text, not booleans.
> - A misspelled key passes when the schema allows additional properties. Read the schema before you trust a green result.
> - Changing the schema to make a file pass hides the mistake. Fix the data, not the rules.
