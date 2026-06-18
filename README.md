# oci-parquet-tools

A minimal OCI image that packages [parquet-tools](https://github.com/apache/parquet-mr) for use in devcontainer builds.

## What it does

The `Containerfile` downloads a pinned release of `parquet-tools` from Maven Central and produces a scratch-based image containing only the JAR and a wrapper script. This keeps the image as small as possible with no unnecessary dependencies.

The image is built via GitHub Actions and published to the GitHub Container Registry at:

```
ghcr.io/thredd-platform/oci-parquet-tools:latest
```

## Usage

Copy the binaries into your devcontainer image:

```dockerfile
COPY --from=ghcr.io/thredd-platform/oci-parquet-tools:latest / /
```

## Version updates

[Renovate](https://docs.renovatebot.com/) is configured to automatically open pull requests when new releases of `parquet-tools` are published to Maven Central, keeping `PARQUET_TOOLS_VERSION` in the `Containerfile` up to date.
