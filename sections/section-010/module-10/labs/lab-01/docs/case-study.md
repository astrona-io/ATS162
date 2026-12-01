# Starting Environment

The lab VM runs Ubuntu 24.04 with yamllint 1.38.0 and yq 4.54.3. The folder `~/probe-162-010-01-01` holds one file, `relay.yaml`, with the settings of the relay service and two comments. The file parses, but `yamllint -s` reports problems from several rules. No `.yamllint` file exists.

Fix the file in place so that it passes `yamllint` in strict mode with the default rules, and keep its settings and comments.
