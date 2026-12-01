# Preview: kubeconform

Kubernetes manifests are YAML files too, and every kind of resource has a schema: a Deployment must have `spec.selector`, `spec.replicas` must be a whole number, and so on. **kubeconform** is a validator that checks manifests against those schemas without a cluster. This page is a short preview; later Kubernetes courses use it on real manifests.

## A manifest with a mistake

Move into the `probe` folder and print the Deployment:

```sh
cd ~/probe
cat deployment.yaml
```

```text
apiVersion: apps/v1
kind: Deployment
metadata:
  name: relay
spec:
  replicas: "2"
  selector:
    matchLabels:
      app: relay
  template:
    metadata:
      labels:
        app: relay
    spec:
      containers:
        - name: relay
          image: nginx:1.27
```

You do not need to understand every key yet. `apiVersion` and `kind` say which kind of resource this is, and `replicas` is the number of copies to run. The number has quotes, so it is a string.

## Run kubeconform

`-summary` adds a line with the totals:

```sh
kubeconform -summary deployment.yaml
echo $?
```

```text
deployment.yaml - Deployment relay is invalid: problem validating schema. Check JSON formatting: jsonschema validation failed with 'https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/master-standalone/deployment-apps-v1.json#' - at '/spec/replicas': got string, want null or integer
Summary: 1 resource found in 1 file - Valid: 0, Invalid: 1, Errors: 0, Skipped: 0
1
```

The message is long, but the end says what is wrong: at `/spec/replicas`, it got a string and wants an integer (or nothing). The path uses `/` instead of `.`, but it points to the same place as `$.spec.replicas` in `check-jsonschema`. The exit code is `1`.

Remove the quotes with `nano deployment.yaml`, so the line reads `replicas: 2`, and run it again with `-verbose`, which also reports valid resources:

```sh
kubeconform -summary -verbose deployment.yaml
```

```text
deployment.yaml - Deployment relay is valid
Summary: 1 resource found in 1 file - Valid: 1, Invalid: 0, Errors: 0, Skipped: 0
```

## Where the schemas come from

The error message shows a web address. `kubeconform` does not ship with the Kubernetes schemas; it reads `apiVersion` and `kind`, then downloads the matching JSON Schema from a public collection on GitHub. Your playground can reach the internet, so this works. Without a network, every resource fails with an error instead:

```text
deployment.yaml - Deployment relay failed validation: failed downloading schema at https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/master-standalone/deployment-apps-v1.json: ...
Summary: 1 resource found in 1 file - Valid: 0, Invalid: 0, Errors: 1, Skipped: 0
```

The line is shortened here. Note `Errors: 1`: the file was not checked at all, which is different from `Invalid`. Pipelines without internet access download the schemas once and point `kubeconform` at a local copy with `-schema-location`. `-kubernetes-version` chooses the schemas of one Kubernetes version instead of the newest.

## Why this matters for Cloud Native

`kubectl apply` would reject this Deployment too, but only when a cluster is there to ask. `kubeconform` runs in a pipeline in a fraction of a second, without a cluster and without credentials, so a manifest with a wrong type never reaches a cluster. It is usually the step right after `yamllint`.

You now know what `kubeconform` checks, how to read its result, and why it needs the network or a local copy of the schemas.

## Common pitfalls

> [!WARNING]
> - `Errors` and `Invalid` are not the same. `Errors` means the file could not be checked, for example because a schema could not be downloaded.
> - Without network access, `kubeconform` cannot download its schemas. Use `-schema-location` with a local copy.
> - A resource kind `kubeconform` has no schema for, such as many custom resources, fails as an error. `-ignore-missing-schemas` skips such resources instead; the summary then counts them as `Skipped`.
