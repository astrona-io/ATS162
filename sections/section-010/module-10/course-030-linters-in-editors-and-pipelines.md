# Linters In Editors And Pipelines

Running `yamllint` by hand works, but people forget. The best time to see a problem is while you type, and the last safe moment is before a change reaches a shared project. This page shows how to lint many files at once and the places where `yamllint` runs on its own.

## Lint a whole folder

`yamllint` accepts folders as well as files. It then checks every YAML file inside, including subfolders. A dot means the current folder:

```sh
cd ~/probe
yamllint .
echo $?
```

If you kept the fixes from the last pages, `yamllint` prints nothing and the exit code is `0`. Otherwise it prints one block per file with problems, each starting with the path of the file, for example `./probe.yaml`. The exit code is `1` as soon as one file has an error.

## In your editor

Most editors can run `yamllint` while you type and underline each problem in the file. The yamllint documentation lists ready-made integrations:

- **Vim** with the ALE plugin, and **Neovim** with the neomake plugin, run `yamllint` on YAML files without extra setup.
- **Emacs** uses the `flycheck-yamllint` package.
- **Visual Studio Code** and **IntelliJ** have plugins that run `yamllint`.

Each plugin runs the same `yamllint` program, so it reads the same `.yamllint` file. Your editor and the command line then agree on the rules. Many editors also have a YAML language server, a helper that checks syntax and can check data against a schema. The schema module of this course comes back to that.

## In a pipeline

A **pipeline** (also called CI, continuous integration) is a set of commands that a server runs on every change to a project, for example on every push to a Git repository. A pipeline step that runs `yamllint .` fails when the exit code is not `0`, so a file with errors cannot be merged by accident. Inside GitHub Actions, `yamllint` notices where it runs and prints its report in the format GitHub uses to show each problem next to its line in the changed file.

The `pre-commit` tool runs checks before Git even makes a commit. The yamllint documentation shows the entry for its configuration file, `.pre-commit-config.yaml`, which is itself a YAML file.

## Why this matters for Cloud Native

Projects that deploy to Kubernetes keep their manifests, Helm values and pipeline files in Git, and a pipeline checks them on every change. `yamllint` is usually the first and fastest step: it runs in under a second and stops a broken file before slower steps such as schema checks or a test deployment.

You now know how to lint a whole folder, how editors run `yamllint` while you type, and how a pipeline uses its exit code to stop a change with errors.

## Common pitfalls

> [!WARNING]
> - A pipeline uses the `.yamllint` file in the repository. A rule you changed only in your editor settings does not count there.
> - `yamllint .` also checks generated files and files from other projects inside the folder. Exclude them with the `ignore` option in `.yamllint` instead of deleting them.
> - `yamllint .` checks `.yamllint` too, because it is a YAML file. A `.yamllint` without `---` at the top gets a `document-start` warning of its own.
> - Without `-s`, warnings do not fail a pipeline step. Decide whether your project wants strict mode.
