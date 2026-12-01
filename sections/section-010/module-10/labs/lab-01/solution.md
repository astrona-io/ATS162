# Make A File Pass yamllint — Solution

You solve this lab by reading the `yamllint` report and fixing each line in `nano`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the lab folder and print the file:

```sh
cd ~/probe-162-010-01-01
cat relay.yaml
```

```text
# Relay settings for the scout network
name:  relay
enabled: yes
port: 7070   
retries: 3
targets:
- outpost
- bridge
#Limits for the relay container
limits:
  cpu: 500m
  memory: 256Mi
retries: 5
```

Line 4 ends in three spaces you cannot see, and the file has no newline after the last line.

## Step 2: read the report

Run the linter in strict mode, as the team does:

```sh
yamllint -s relay.yaml
```

```text
relay.yaml
  2:1       warning  missing document start "---"  (document-start)
  2:7       error    too many spaces after colon  (colons)
  3:10      warning  truthy value should be one of [false, true]  (truthy)
  4:11      error    trailing spaces  (trailing-spaces)
  7:1       error    wrong indentation: expected at least 1  (indentation)
  9:2       warning  missing starting space in comment  (comments)
  13:1      error    duplication of key "retries" in mapping  (key-duplicates)
  13:11     error    no new line character at the end of file  (new-line-at-end-of-file)

```

Eight problems, from seven rules. Each fix is small.

## Step 3: fix the file (checks `lint-clean`, `data-kept` and `comments-kept`)

Open the file with `nano relay.yaml` and change it like this:

- Add `---` as a new first line (`document-start`).
- Write `name: relay` with one space after the colon (`colons`).
- Write `enabled: true` (`truthy`). The task says the value is the boolean `true`.
- Remove the spaces after `7070` (`trailing-spaces`).
- Indent the two list items under `targets` by two spaces (`indentation`).
- Write `# Limits for the relay container` with a space after `#` (`comments`).
- Delete the line `retries: 3` (`key-duplicates`). The task says `retries` is `5`, which is also the value a parser reads today: with a duplicate key, the last one wins.
- Press Enter after the last line, so the file ends with a newline (`new-line-at-end-of-file`). `nano` adds it when you save.

The file then looks like this:

```yaml
---
# Relay settings for the scout network
name: relay
enabled: true
port: 7070
targets:
  - outpost
  - bridge
# Limits for the relay container
limits:
  cpu: 500m
  memory: 256Mi
retries: 5
```

Save with Ctrl+O and Enter, leave with Ctrl+X, and run the linter again:

```sh
yamllint -s relay.yaml
echo $?
```

```text
0
```

No report and exit code `0`: the file is clean, even in strict mode. Check two values with `yq`, which follows YAML 1.2:

```sh
yq '.enabled | tag' relay.yaml
yq .retries relay.yaml
```

```text
!!bool
5
```

## Step 4: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

To undo your edits, run `astrona reset`; it builds the lab again from the start.

## Common pitfalls

> [!WARNING]
> - `enabled: "yes"` passes the linter, because a quoted word is clearly text. But then `enabled` is a string, not the boolean `true`, and the `data-kept` check fails.
> - Deleting `retries: 5` instead of `retries: 3` makes the file clean but changes the value to `3`.
> - Removing the comment that `yamllint` reports also silences the `comments` rule, but the `comments-kept` check wants both comments. Add the space after `#` instead.
