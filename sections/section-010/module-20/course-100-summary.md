# Summary

`jq` queries JSON and `yq` queries YAML with almost the same filter language. A path walks into the data: `.network` is a key, `.stations[0]` the first item of a list, and `.stations[].name` the name of every item. A missing key gives `null`. The pipe `|` sends each result into the next step, and `select(condition)` keeps only the items where the condition is true. `[...]` collects results into one list, `length` counts, `keys` lists the keys and `tag` prints the YAML type.

`jq` prints JSON, so strings keep their quotes until you add `-r`. `yq` prints YAML and plain strings by default; `-o json` turns its output into JSON. `jq keys` sorts the keys, `yq keys` keeps the file order. Always put a filter in single quotes.

`=` sets a value, `+=` adds items to a list and `del(...)` removes keys or items. Quotes decide the type: `"15"` is a string, `15` a number. To change a selected item, put the whole left side in parentheses: `(.stations[] | select(.name == "bridge") | .enabled) = true`. Without them, the result is only the selected item, and `-i` writes that over the whole file. `yq -i` saves a change in place and keeps comments. `jq` has no `-i`, so write to a new file and move it.

Key facts to remember:

- `.key`, `.list[0]`, `.list[]`, `|`, `select(...)`, `[...]`, `length`.
- `jq -r` for plain text; `yq -o json` for JSON output.
- `yq -i` changes the file; run the filter without `-i` first.
- Parentheses around a selecting left side of `=`.

<!-- astrona:playground:destroy -->
