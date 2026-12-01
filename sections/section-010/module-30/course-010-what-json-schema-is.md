# What JSON Schema Is

**JSON Schema** is a way to describe the shape of data: which keys a mapping must have, what type each value has, and which values are allowed. A schema is itself a JSON document. A **validator** is a program that reads a schema and a data file, and reports every place where the data breaks a rule.

This page reads the schema of the relay settings, one keyword at a time.

## The relay schema

Move into the `probe` folder and print the schema:

```sh
cd ~/probe
cat relay.schema.json
```

```text
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "Relay settings",
  "type": "object",
  "required": ["name", "port", "mode"],
  "additionalProperties": false,
  "properties": {
    "name": {"type": "string"},
    "port": {"type": "integer", "minimum": 1, "maximum": 65535},
    "mode": {"enum": ["active", "standby"]},
    "debug": {"type": "boolean"},
    "targets": {
      "type": "array",
      "items": {"type": "string"}
    }
  }
}
```

Each key in the schema is a **keyword**, a rule the validator knows:

- `$schema` names the version of JSON Schema this file uses. `2020-12` is the current one. Validators use it to pick the right rules.
- `title` is a name for people. It changes nothing in the check.
- `type: object` says the data must be a mapping. JSON calls a mapping an object, and a list an array.
- `required` lists the keys that must be there: `name`, `port` and `mode`. `debug` and `targets` may be left out.
- `additionalProperties: false` forbids every key that `properties` does not list. A misspelled key such as `retires` is then an error instead of a setting nobody reads.
- `properties` gives one small schema per key.

## Types and limits

JSON Schema has seven types: `string`, `integer`, `number`, `boolean`, `null`, `object` and `array`. `integer` is a whole number; `number` also allows `0.5`. The schema for each key uses them:

- `name` must be a `string`.
- `port` must be an `integer` from 1 to 65535. `minimum` and `maximum` set the limits, and both are allowed values themselves.
- `mode` has no type but an `enum`, a list of the only allowed values: `active` or `standby`.
- `debug` must be a `boolean`, so `true` or `false`.
- `targets` must be an `array`, and `items` says that every item in it must be a `string`.

## Why a JSON schema checks YAML

A validator never checks the text of a file. It first reads the file into data, the same data you see with `yq -o json`:

```sh
cat relay.yaml
yq -o json . relay.yaml
```

```text
# Settings for the relay service
name: relay
port: 7070
mode: active
debug: false
targets:
  - outpost
  - bridge
{
  "name": "relay",
  "port": 7070,
  "mode": "active",
  "debug": false,
  "targets": [
    "outpost",
    "bridge"
  ]
}
```

![Diagram: check-jsonschema reads relay.yaml as YAML 1.2 into data without comments, then checks the data against relay.schema.json and reports $.port as a string where an integer is required](images/validate.svg)

YAML and JSON describe the same data: mappings, lists, strings, numbers, booleans and `null`. So one schema checks both formats. Comments and the style of the file are gone after reading, so a schema never sees them; that is the linter's job.

This also means the YAML version decides the result. Under YAML 1.2, `port: "7070"` is a string and `debug: no` is the text `no`, so both break this schema. The next page shows the errors.

## Why this matters for cloud native

Every Kubernetes resource has a schema. The API server publishes them in the OpenAPI format, which builds on JSON Schema, `kubectl explain` prints parts of them, and custom resources carry their own schema in their definition. Helm charts can ship a `values.schema.json` that checks the values a user gives. Reading a schema tells you exactly which keys and values a tool accepts, without guessing from examples.

You now know how to read a JSON Schema with `type`, `required`, `properties`, `enum`, `minimum`, `maximum`, `items` and `additionalProperties`, and why it checks YAML as well as JSON.

## Common pitfalls

> [!WARNING]
> - Without `additionalProperties: false`, a misspelled key passes the check. The schema only checks the keys it lists.
> - A key in `properties` is not required. Add it to `required` when it must be there.
> - `integer` rejects `0.5`; `number` accepts it. Pick the type that matches the setting.
> - A schema checks data, not text. Comments and indentation are invisible to it; quotes matter only because they change the type of a value.
