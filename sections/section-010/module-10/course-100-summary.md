# Summary

A parser only checks that a file follows the rules of its format. A linter such as `yamllint` also reports lines that break rules of style and safety, even in a file that parses. Run it with the names of files or folders: `yamllint probe.yaml` or `yamllint .`.

Each line of the report has a position (`line:column`), a level (`error` or `warning`), a message and the rule name in brackets. `yamllint` prints nothing for a clean file. It exits with `0` when there is no error, `1` when there is at least one error, and, in strict mode (`-s`), `2` when there are only warnings. Pipelines and editors use this exit code and the same report.

The default rules want `---` at the start of a file, no trailing spaces, the same indentation on every level with lists indented under their key, lines of at most 80 characters, and only `true` and `false` as booleans. Change them with the `relaxed` preset (`-d relaxed`), with a `.yamllint` file that starts with `extends: default` and changes single rules, or with a `# yamllint disable-line rule:<name>` comment for one line.

The `truthy` rule exists because YAML 1.1 read `yes`, `no`, `on` and `off` as booleans, while YAML 1.2 reads them as text. `yq` follows YAML 1.2 and PyYAML follows YAML 1.1, so the same file means two things. Write `true` or `false` for a boolean and quote a word you mean as text.

Key facts to remember:

- `yamllint file.yaml`: nothing printed and exit code `0` means clean.
- `line:column level message (rule)`: use the rule name to change the rule.
- `.yamllint` with `extends: default`, `-d relaxed`, `disable-line` comments, `-s` for strict mode.
- Only `true` and `false` mean the same in YAML 1.1 and YAML 1.2.

<!-- astrona:playground:destroy -->
