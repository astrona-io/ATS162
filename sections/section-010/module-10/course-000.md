# Linting YAML

A YAML file can parse without a single error and still cause trouble. Its indentation may be different in every block, a line may end in invisible spaces, and a value like `no` may be read as `false` by one tool and as the text `no` by another. A linter finds these problems before a person or a program trips over them.

This module uses `yamllint`, the most common linter for YAML. You run it on the probe settings, read its report, fix each problem, and change its rules for your own project.

## What you will learn

After this module, you can:

- explain the difference between a parser error and a linter report;
- run `yamllint` on a file or a folder, and read each line of its report: position, level, message and rule;
- use the exit code of `yamllint` to tell a clean file from a file with errors or warnings;
- fix the most common problems: a missing `---`, trailing spaces, wrong indentation, long lines and truthy values;
- change the rules with a `.yamllint` file, a preset or a comment for one line;
- explain why `yamllint` warns about `yes`, `no`, `on` and `off`;
- name the ways to run `yamllint` in an editor and in a pipeline.

## How the module is laid out

You start with **What A Linter Checks**, where you run `yamllint` and fix the probe settings line by line. **Rules And The Configuration File** shows how to change the rules and why the truthy rule exists, and a graded lab follows it. **Linters In Editors And Pipelines** closes the module with the places where `yamllint` runs without you typing the command.

## Before you start

You need a terminal and the commands `cd`, `ls`, `cat` and `nano`. You also need the basics of YAML: a mapping is a set of `key: value` pairs, nesting is shown with spaces, and each list item starts with `- `. `yq '.port' file.yaml` prints the value of the key `port` from a YAML file.

## Your playground

Your playground is a small Ubuntu virtual machine with `yamllint` 1.38.0, `yq` 4.54.3 and `jq` 1.8.2 installed. Your home folder holds one folder, `probe`, with the settings of the probe service in `probe.yaml`. The file parses, but it has several problems for the linter to find.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
