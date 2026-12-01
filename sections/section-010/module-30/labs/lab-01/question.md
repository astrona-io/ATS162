# Validate Files Against A Schema

The folder `~/probe-162-010-03-01` holds the settings of two services, `relay.yaml` and `scout.yaml`, and the schema for each, `relay.schema.json` and `scout.schema.json`. The release pipeline now validates both files with `check-jsonschema`, and both fail.

1. Fix `relay.yaml` so that it passes `check-jsonschema --schemafile relay.schema.json relay.yaml`. The relay uses port `8080`, is enabled, and retries `3` times.
2. Fix `scout.yaml` so that it passes `check-jsonschema --schemafile scout.schema.json scout.yaml`. The scout runs version `2.10` and has one sensor, `camera`.
3. Keep every other value as it is.

You are done when `astrona submit --watch` shows every check passing. Do not change the schema files, and work offline: everything you need is in the folder.
