# Summary

A JSON Schema describes the shape of data in JSON. `type` sets the type (`string`, `integer`, `number`, `boolean`, `null`, `object` or `array`), `properties` gives a schema per key, `required` lists the keys that must be there, `enum` lists the only allowed values, `minimum` and `maximum` limit numbers, `items` checks every item of a list, and `additionalProperties: false` forbids keys the schema does not list. A validator reads the file into data first, so one schema checks JSON and YAML alike, and comments and indentation do not matter.

`check-jsonschema --schemafile relay.schema.json relay.yaml` prints `ok -- validation done` and exits with `0` for a valid file. For a broken file, it prints one line per error with the file, a path such as `$.port` and a message, and exits with `1`. It reads YAML with YAML 1.2 rules, so `"7070"` is a string and `no` is text, not a boolean. Fix the data, not the schema. `--check-metaschema` checks the schema itself, and `--builtin-schema` brings schemas for Compose files, GitHub workflows and more. Editors check the same schemas while you type through the YAML language server, with a `# yaml-language-server: $schema=...` comment, an editor setting or the SchemaStore catalog.

`kubeconform` validates Kubernetes manifests without a cluster. It downloads the schema for each `apiVersion` and `kind` from GitHub, so it needs the network or a local copy given with `-schema-location`. `Invalid` means the resource breaks its schema; `Errors` means it could not be checked.

Key facts to remember:

- `required`, `enum`, `additionalProperties: false` catch missing keys, wrong values and typos.
- `check-jsonschema --schemafile <schema> <files>`; `$.path` points to each error.
- Quotes and YAML 1.2 decide the type the schema sees.
- `kubeconform -summary <manifest>` needs its schemas from the network or a local copy.

<!-- astrona:playground:destroy -->
