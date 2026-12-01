# Validating With Schemas

A linter checks how a file is written. It cannot tell you that a port must be a number, that `mode` may only be `active` or `standby`, or that a key is spelled wrong. Those are rules about the data itself, and they belong to one kind of file: relay settings follow other rules than a Kubernetes Deployment. A **schema** writes those rules down, so a program can check any file against them.

This module uses JSON Schema, the most common way to write such rules for JSON and YAML, and `check-jsonschema` to apply them. It ends with a preview of `kubeconform`, which does the same for Kubernetes manifests.

## What you will learn

After this module, you can:

- read a JSON Schema: `type`, `properties`, `required`, `enum`, `minimum` and `maximum`, `items` and `additionalProperties`;
- explain why a schema written for JSON also checks YAML files;
- validate a YAML file against a schema with `check-jsonschema`, and read each error by its path;
- fix the errors that come from YAML types, such as a quoted number or `no` read as text under YAML 1.2;
- connect a schema to your editor so it checks while you type;
- describe what `kubeconform` checks in a Kubernetes manifest, and why it needs the network.

## How the module is laid out

**What JSON Schema Is** reads the relay schema line by line. **Validate With check-jsonschema** runs it against good and broken files and shows how editors use schemas; a graded lab follows it. **Preview: kubeconform** closes the module with schemas for Kubernetes.

## Before you start

You need a terminal, the commands `cd`, `cat` and `nano`, and the YAML types: strings, numbers, booleans, `null`, mappings and lists. You should know that YAML 1.2 reads `no` as text and only `true` and `false` as booleans, and how `yq -o json` turns YAML into JSON.

## Your playground

Your playground is a small Ubuntu virtual machine with `check-jsonschema` 0.39.0, `kubeconform` 0.8.0, `yq` 4.54.3 and `jq` 1.8.2 installed. Your home folder holds one folder, `probe`, with the schema of the relay settings, a valid settings file, two broken ones, and a small Kubernetes Deployment with a mistake.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
