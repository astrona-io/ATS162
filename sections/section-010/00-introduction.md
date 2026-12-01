# Validating And Querying

A parser tells you only one thing: whether a file follows the rules of its format. It does not tell you whether the file is written in a clean, safe way, whether the port is a number, or whether a key has a typo. And when a file grows to hundreds of lines, reading it with `cat` is no longer a good way to find one value. This section gives you the tools for both problems.

The section starts with a linter. `yamllint` reads a YAML file and reports every line that breaks one of its rules, such as wrong indentation, trailing spaces or a value like `yes` that two YAML versions read differently. You learn to read its report, fix each problem and change its rules.

Next, you query files. `jq` reads JSON and `yq` reads YAML with the same kind of expressions: paths, filters and `select`. You pull single values and lists out of a file, and then change, add and delete values with `yq`, which keeps the comments of a YAML file.

The section ends with schemas. A JSON Schema describes the shape of valid data, and `check-jsonschema` validates a YAML or JSON file against it. A short preview shows `kubeconform`, which does the same for Kubernetes manifests.

## What you will learn

When you finish this section, you will be able to:

- Run `yamllint`, read its report and fix each problem it finds.
- Configure `yamllint` with a `.yamllint` file and disable a rule for one line.
- Explain why `yamllint` warns about `yes`, `no`, `on` and `off`, and how YAML 1.1 and YAML 1.2 read them.
- Read values with `jq` and `yq`, iterate over a list and filter it with `select`.
- Change, add and delete values in a YAML file with `yq -i`.
- Read a JSON Schema and validate a file against it with `check-jsonschema`.
- Explain what `kubeconform` checks and why it needs the Kubernetes schemas.
