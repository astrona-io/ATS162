---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one small edit.

## The file passes, but the check says its values changed

The checks compare the values too. `relay.yaml` must hold port `8080`, `enabled: true` and `retries: 3`, and `scout.yaml` must hold version `"2.10"` with quotes and `camera` as its only sensor. Deleting a key or shortening the version makes the schema pass but keeps the check red.

## version is still a number

`yq '.version | tag' scout.yaml` prints `!!float` without quotes. Write `version: "2.10"` with double quotes.

## enabled is still text

`yes`, `on` and `y` are text under YAML 1.2. Write `enabled: true`.

## schemas-kept fails although both files pass

A schema file changed. The checks validate against the original schemas, so a changed schema helps nothing. Run `astrona reset` and fix only the data files.

## check-jsonschema says the file failed to parse

`Several files failed to parse.` means a YAML syntax error stops the file from being read at all, so no schema rule was checked. A list item without a space after the dash, such as `-camera`, is a common cause. The error names the line; write `  - camera` with a space after `-`.
