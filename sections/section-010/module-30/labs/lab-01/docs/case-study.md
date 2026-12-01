# Starting Environment

The lab VM runs Ubuntu 24.04 with check-jsonschema 0.39.0 and yq 4.54.3. The folder `~/probe-162-010-03-01` holds two settings files, `relay.yaml` and `scout.yaml`, each with a comment, and a JSON Schema for each, `relay.schema.json` and `scout.schema.json`. Both schemas forbid unknown keys. Both settings files fail validation.

Fix the two settings files so that each passes its schema with the values the task names, without changing the schemas.
