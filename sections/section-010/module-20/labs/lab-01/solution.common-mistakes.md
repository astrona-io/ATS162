---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. Most are fixed with one command.

## fleet.yaml holds only the bridge station

A change without parentheses around the selecting left side, such as `.stations[] | select(.name == "bridge") | .channel = 15`, returns only the bridge, and `-i` writes that over the file. The network, the other stations and the comments are lost. Run `astrona reset` to build the lab again, and write `(.stations[] | select(.name == "bridge") | .channel) = 15`.

## enabled.txt has quotes

`jq` without `-r`, or `yq -o json`, prints `"harbor"` with quotes. Run `yq '.stations[] | select(.enabled) | .name' fleet.yaml > enabled.txt` again; `>` replaces the old content.

## The channel is a string

`yq '.stations[1].channel | tag' fleet.yaml` prints `!!str` when you wrote `= "15"`. Set it again with `= 15`, without quotes.

## radar is in the sensors twice

Each `+=` adds the item again. Set the whole list instead: `(.stations[] | select(.name == "bridge") | .sensors) = ["camera", "radar"]`.

## A comment is gone

The checks want both comments. If you edited the file with a tool that drops comments, add them back in `nano` at the places shown in the task, or run `astrona reset` and use `yq -i`, which keeps them.
