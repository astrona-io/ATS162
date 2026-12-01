# Validate Files Against A Schema — Solution

You solve this lab by running `check-jsonschema`, reading each error by its path, and fixing the value in `nano`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the lab folder and run both checks:

```sh
cd ~/probe-162-010-03-01
check-jsonschema --schemafile relay.schema.json relay.yaml
check-jsonschema --schemafile scout.schema.json scout.yaml
```

```text
Schema validation errors were encountered.
  relay.yaml::$: Additional properties are not allowed ('retires' was unexpected)
  relay.yaml::$.port: '8080' is not of type 'integer'
  relay.yaml::$.enabled: 'yes' is not of type 'boolean'
Schema validation errors were encountered.
  scout.yaml::$.version: 2.1 is not of type 'string'
  scout.yaml::$.sensors: 'camera' is not of type 'array'
```

Print the schemas with `cat relay.schema.json scout.schema.json` to see the rules behind each error.

## Step 2: fix the relay (check `relay-valid`)

Open the file with `nano relay.yaml`:

```text
# Relay settings for the survey network
name: relay
port: "8080"
enabled: yes
retires: 3
targets:
  - harbor
  - summit
```

- `$.port`: the quotes make `8080` a string. Write `port: 8080`.
- `$.enabled`: under YAML 1.2, which `check-jsonschema` follows, `yes` is text. Write `enabled: true`.
- `$`: the schema forbids unknown keys, and `retires` is a typo. Rename it to `retries`.

Save with Ctrl+O and Enter, leave with Ctrl+X, and check again:

```sh
check-jsonschema --schemafile relay.schema.json relay.yaml
```

```text
ok -- validation done
```

## Step 3: fix the scout (check `scout-valid`)

Open the file with `nano scout.yaml`:

```text
# Scout settings
name: scout
version: 2.10
sensors: camera
interval: 30
```

- `$.version`: `2.10` without quotes is a number, and a number drops the trailing zero, so the validator sees `2.1`. The schema wants a string. Write `version: "2.10"`.
- `$.sensors`: one sensor is still a list. Write `sensors:` and, on the next line, `  - camera`.

The fixed file:

```yaml
# Scout settings
name: scout
version: "2.10"
sensors:
  - camera
interval: 30
```

```sh
check-jsonschema --schemafile scout.schema.json scout.yaml
yq '.version | tag' scout.yaml
```

```text
ok -- validation done
!!str
```

## Step 4: keep the schemas (check `schemas-kept`)

This check passes once both files are valid and both schema files are as you found them. If you changed a schema, run `astrona reset` and fix the data files only.

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

To undo your edits, run `astrona reset`; it builds the lab again from the start.

## Common pitfalls

> [!WARNING]
> - `version: "2.1"` passes the schema but changes the version. The task wants `2.10`.
> - Deleting `retires: 3` also passes the schema, but the relay must retry `3` times. Rename the key instead.
> - Loosening a schema makes `check-jsonschema` pass in the workspace, but the checks validate against the original schemas.
