---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one small edit.

## yamllint still reports trailing spaces

Trailing spaces are invisible in `nano`. Run `cat -A relay.yaml`: it shows the end of each line as `$`, so `port: 7070   $` has three spaces to remove. Put the cursor after `7070` and press Delete until the `$` follows the number.

## The list is still wrong

`expected at least 1` means the list items must be indented under `targets`. Put two spaces before each `- `, so the dash lines up under the `a` of `targets`.

## data-kept fails although the file is clean

`yamllint` checks style, not values. The `data-kept` check reads the file with YAML 1.2 rules and compares types: `enabled` must be `true` without quotes, `retries` must be `5`, and `port` must be the number `7070`. A quoted `"yes"` or a deleted `retries: 5` keeps this check red.

## lint-clean fails because of a comment

A `# yamllint disable-line` or `# yamllint disable` comment switches a rule off, and the task does not allow that. Remove the comment and fix the line it excused.

## comments-kept fails

The check wants the text of both comments, each on a comment line. If you deleted `#Limits for the relay container` to silence the `comments` rule, add it back as `# Limits for the relay container`.
