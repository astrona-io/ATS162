# Rules And The Configuration File

The rules of `yamllint` are a starting point, not a law. A project may allow longer lines, or turn a rule off for one special line. This page shows the three ways to change the rules, and explains the one rule that exists because of two YAML versions: `truthy`.

## Presets: default and relaxed

`yamllint` ships with two sets of rules, called **presets**. `default` is the one you have used so far. `relaxed` turns several errors into warnings and switches some rules off. `-d` chooses the configuration on the command line. Move into the `probe` folder and try the relaxed preset on the fixed file from the last page:

```sh
cd ~/probe
yamllint -d relaxed probe.yaml
echo $?
```

```text
probe.yaml
  12:81     warning  line too long (95 > 80 characters)  (line-length)

0
```

The long line is now only a warning, so the exit code is `0`. Presets are quick, but they change many rules at once. Most projects pick one rule to change instead.

## The .yamllint file

When `yamllint` starts, it looks for a configuration file named `.yamllint`, `.yamllint.yaml` or `.yamllint.yml` in the current folder and the folders above it. The file is YAML itself. Create it with `nano .yamllint`:

```yaml
extends: default

rules:
  line-length:
    max: 100
```

`extends: default` starts from the default rules. The `rules` mapping changes one of them: the `line-length` rule now allows 100 characters. The file name starts with a dot, so `ls` hides it; `ls -a` shows it. Run the linter again:

```sh
yamllint probe.yaml
echo $?
```

```text
0
```

`yamllint` prints nothing, and the exit code is `0`. The file is clean under the project's rules. Every rule has its own options, and the yamllint documentation lists them. A rule can also be switched off completely with `disable`, for example `document-start: disable`.

To undo, remove the file with `rm .yamllint`. The long line is an error again.

## A comment for one line

Sometimes one line has a good reason to break a rule, such as a long web address. A comment can switch a rule off for that line only. Add it at the end of the long line:

```yaml
description: The probe collects readings from the camera and the spectrometer every ten seconds  # yamllint disable-line rule:line-length
```

`yamllint probe.yaml` now prints nothing and exits with `0`, even without the `.yamllint` file. The parser treats the comment like any other comment, so the data does not change. Use this sparingly: every comment like this is a rule the file no longer follows.

## Strict mode

A file with only warnings exits with `0`. When warnings must count too, use **strict mode** with `-s`. Here a small file has one warning:

```sh
printf -- '---\nname: probe\ndebug: no\n' > warn.yaml
yamllint -s warn.yaml
echo $?
```

```text
warn.yaml
  3:8       warning  truthy value should be one of [false, true]  (truthy)

2
```

In strict mode, `yamllint` exits with `2` when it found warnings but no errors. Without `-s`, the same file exits with `0`. Remove the test file with `rm warn.yaml`.

## Why the truthy rule exists

YAML has two versions in daily use. YAML 1.2, the current specification, knows only `true` and `false` as booleans. YAML 1.1, the version before it, also read `yes`, `no`, `on`, `off`, `y` and `n` as booleans. Many tools still follow YAML 1.1, so the same file means two different things.

`yq` follows YAML 1.2. Ask it for the type of `no`:

```sh
yq '.debug | tag' warn.yaml
```

Run the `printf` command above again first if you removed the file. The answer:

```text
!!str
```

PyYAML, a popular Python library for YAML, follows YAML 1.1. Your playground has it in `/opt/yaml-tools`. Read the same value with it:

```sh
/opt/yaml-tools/bin/python3 -c 'import yaml; print(yaml.safe_load("debug: no"))'
```

```text
{'debug': False}
```

One tool reads the text `no`, the other the boolean `false`. That is why the `truthy` rule wants only `true` and `false`: those two words mean the same in both versions. Write `true` or `false` for a boolean, and put quotes around a word such as `"no"` when you mean the text. The rule also checks keys: the key `on` in a GitHub Actions workflow is reported too, which is why the yamllint documentation shows that file with a `disable-line` comment.

## Why this matters for Cloud Native

`kubectl` turns a YAML manifest into JSON with a library that follows the YAML 1.1 boolean rules, while `yq` and many newer tools follow YAML 1.2. A `yes` that one tool reads as text and another as `true` is a bug that is hard to find. The `truthy` rule removes it at the source.

You now know how to choose a preset, change a rule in a `.yamllint` file, switch a rule off for one line, use strict mode, and why `yamllint` wants only `true` and `false`.

## Common pitfalls

> [!WARNING]
> - `.yamllint` starts with a dot, so `ls` does not show it. Use `ls -a` when the linter behaves differently than you expect.
> - A `.yamllint` file without `extends: default` starts from no rules at all for the rules it does not list. Always extend a preset.
> - A `disable-line` comment must be on the line it excuses, at the end. A `disable` comment without `-line` switches the rule off for the rest of the file.
> - Fixing a truthy warning can change the data for a YAML 1.1 tool. Decide whether the value is a boolean (`false`) or text (`"no"`), and write it that way.
