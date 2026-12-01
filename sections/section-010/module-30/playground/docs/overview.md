# Guided Practice: Validating With Schemas

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with `check-jsonschema` 0.39.0, `kubeconform` 0.8.0, `yq` 4.54.3 and `jq` 1.8.2. You are logged in as the user `student`. Your home folder holds one folder, `probe`, with these files:

- `relay.schema.json`, a JSON Schema for the relay settings;
- `relay.yaml`, relay settings that follow the schema;
- `broken.yaml` and `extra.yaml`, relay settings with mistakes;
- `deployment.yaml`, a Kubernetes Deployment whose `replicas` value is a string.

The terminal starts in another folder, so move into `probe` first:

```sh
cd ~/probe
```

## Things to try

1. Run `check-jsonschema --schemafile relay.schema.json relay.yaml`, then the same for `broken.yaml` and `extra.yaml`.
2. Fix `broken.yaml` in `nano` until it passes.
3. Remove `"additionalProperties": false` from a copy of the schema and check `extra.yaml` against the copy.
4. Check the schema itself with `check-jsonschema --check-metaschema relay.schema.json`.
5. Run `kubeconform -summary deployment.yaml`, fix the quotes, and run it again. `kubeconform` downloads its schemas, so this step needs internet access.

## Clean up

Nothing here touches anything outside the `probe` folder. To start over, end the playground and start it again. The playground is removed when you finish the module.
