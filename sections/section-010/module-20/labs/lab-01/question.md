# Pull And Change Values With yq

The folder `~/probe-162-010-02-01` holds `fleet.yaml`, the stations of the survey network. The operations team needs a list of the active stations and three changes to the file.

1. Write the names of all stations whose `enabled` is `true` into `enabled.txt` in the same folder: one name per line, in the order of the file, without quotes.
2. In `fleet.yaml`, set the `channel` of the station `bridge` to the number `15`, and add `radar` to the end of its `sensors`.
3. Remove the key `owner` from `fleet.yaml`.

You are done when `astrona submit --watch` shows every check passing. Change `fleet.yaml` in place and keep its comments and every other value.
