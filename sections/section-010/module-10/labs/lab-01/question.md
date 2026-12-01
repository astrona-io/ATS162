# Make A File Pass yamllint

The folder `~/probe-162-010-01-01` holds `relay.yaml`, the settings of the relay service. The file parses, but the team now runs `yamllint` in strict mode with the default rules on every change, and the file fails.

1. Fix `relay.yaml` in place so that `yamllint -s relay.yaml` reports no problem with the default rules.
2. Keep the relay settings: `enabled` is the boolean `true`, `retries` is `5`, and every other value stays as it is.
3. Keep both comments in the file.

You are done when `astrona submit --watch` shows every check passing. Do not add `yamllint` comments or a `.yamllint` file to switch rules off, and do not rename the file.
