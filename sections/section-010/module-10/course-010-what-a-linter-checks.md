# What A Linter Checks

A parser reads a file and either builds the data or stops with an error. It has no opinion about how the file is written, as long as the rules of the format are met. A **linter** is a program that reads a file and reports lines that break a rule of style or safety, even when the file parses. The name comes from `lint`, an early tool that checked C programs for suspicious code.

This page runs `yamllint` on the probe settings, explains each line of its report, and fixes the file step by step.

## A file that parses

Move into the `probe` folder and print the settings:

```sh
cd ~/probe
cat probe.yaml
```

```text
# Settings for the probe telemetry service
name: probe
debug: no
port: 8080 
engine:
    type: ion
    thrust: 0.5
sensors:
- camera
- spectrometer
description: The probe collects readings from the camera and the spectrometer every ten seconds
```

There is a space after `8080` that you cannot see. Ask `yq` for one value:

```sh
yq .name probe.yaml
```

```text
probe
```

The file parses, so `yq` has no complaint. But the `engine` block uses four spaces while the list uses none, one line is very long, and `debug: no` means `false` to some tools and the text `no` to others.

## Run yamllint

`yamllint` takes the names of the files to check:

```sh
yamllint probe.yaml
```

```text
probe.yaml
  2:1       warning  missing document start "---"  (document-start)
  3:8       warning  truthy value should be one of [false, true]  (truthy)
  4:11      error    trailing spaces  (trailing-spaces)
  9:1       error    wrong indentation: expected 4 but found 0  (indentation)
  11:81     error    line too long (95 > 80 characters)  (line-length)

```

The report starts with the file name, then has one line per problem. Each line has four parts:

- **Position:** line and column, so `4:11` is line 4, character 11. That is the invisible space after `8080`.
- **Level:** `error` or `warning`. An error is a problem the rule set treats as serious; a warning is a smaller one.
- **Message:** what is wrong, in plain words.
- **Rule:** the name of the rule in brackets, such as `(trailing-spaces)`. You use this name to change the rule later.

Here is what each rule wants:

- `document-start`: a YAML file can hold several documents, and `---` marks the start of one. The default rules want every file to start with `---`, even when it holds only one document.
- `truthy`: a value that looks like a boolean, such as `no`, must be written as `true` or `false`. The next page explains why.
- `trailing-spaces`: no spaces at the end of a line.
- `indentation`: every level uses the same number of spaces. The first indented block, `engine`, used four, so `yamllint` expects four everywhere, and a list must be indented under its key.
- `line-length`: no line longer than 80 characters.

## The exit code

Every command ends with an **exit code**, a number that tells the shell whether it succeeded. `0` means success. The shell keeps the exit code of the last command in `$?`:

```sh
yamllint probe.yaml
echo $?
```

The report is the same as above, followed by the exit code:

```text
1
```

`yamllint` exits with `1` when it found at least one error, and with `0` when it found none. A file with only warnings still exits with `0`. Scripts and pipelines use this number to stop when a file has errors.

When another program reads the report, one line per problem is easier to process. `-f parsable` prints the file name on every line:

```sh
yamllint -f parsable probe.yaml
```

```text
probe.yaml:2:1: [warning] missing document start "---" (document-start)
probe.yaml:3:8: [warning] truthy value should be one of [false, true] (truthy)
probe.yaml:4:11: [error] trailing spaces (trailing-spaces)
probe.yaml:9:1: [error] wrong indentation: expected 4 but found 0 (indentation)
probe.yaml:11:81: [error] line too long (95 > 80 characters) (line-length)
```

## Fix the file

Open the file with `nano probe.yaml` and fix four of the five problems: add `---` as the first line, write `debug: false`, remove the space after `8080`, and use two spaces for every level, including the list. The file then looks like this:

```yaml
---
# Settings for the probe telemetry service
name: probe
debug: false
port: 8080
engine:
  type: ion
  thrust: 0.5
sensors:
  - camera
  - spectrometer
description: The probe collects readings from the camera and the spectrometer every ten seconds
```

Save with Ctrl+O and Enter, leave with Ctrl+X, and run the linter again:

```sh
yamllint probe.yaml
```

```text
probe.yaml
  12:81     error    line too long (95 > 80 characters)  (line-length)

```

Only the long line is left. It moved to line 12, because the file has one more line now. The next page fixes it by changing the rule. When `yamllint` finds no problem, it prints nothing at all and exits with `0`.

## Why this matters for Cloud Native

Kubernetes manifests, Compose files and the pipelines that deploy them are YAML, and many people edit the same files. A linter keeps them in one style, so a change shows up as a small, clear difference in a review. It also catches values such as `no` that tools read in different ways, before they reach a running system.

You now know how to run `yamllint`, read the position, level, message and rule of each problem, use its exit code, and fix the most common problems by hand.

## Common pitfalls

> [!WARNING]
> - A file that parses is not a clean file. `yq` and `kubectl` accept files that `yamllint` reports.
> - Trailing spaces are invisible in most editors. Trust the column in the report, or use `cat -A probe.yaml`, which shows the end of each line as `$`.
> - The `indentation` rule takes the number of spaces from the first indented block. Use two spaces everywhere, and indent list items under their key.
> - A file with only warnings exits with `0`. If warnings must stop a script, use strict mode, which the next page shows.
