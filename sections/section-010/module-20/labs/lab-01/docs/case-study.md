# Starting Environment

The lab VM runs Ubuntu 24.04 with yq 4.54.3 and jq 1.8.2. The folder `~/probe-162-010-02-01` holds one file, `fleet.yaml`: the survey network, its owner and four stations, each with a name, a channel, an `enabled` switch and a list of sensors. The file has two comments. `enabled.txt` does not exist yet.

Write the names of the enabled stations into `enabled.txt`, change the bridge station and remove the owner, keeping everything else in `fleet.yaml`.
