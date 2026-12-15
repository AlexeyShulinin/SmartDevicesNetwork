# SmartDevicesNetwork API

This project provides API to smart device nodes and network emulation

## CI and releases

The **CI and release** workflow runs lint, a .NET 10 test matrix on Linux,
Windows and macOS, build, a NuGet vulnerability scan and Docker packaging for
pull requests to `master`. Test reports, the dependency audit and the packaged
image are retained as workflow artifacts for seven days. The checks are also
available as a reusable workflow.

To release, configure the repository variable `DOCKERHUB_USERNAME` with the
Docker Hub login and the repository secret `DOCKERHUB_TOKEN` with an access token
that can push the image. If the image belongs to a different namespace, such as
an organization, set the repository variable `DOCKERHUB_NAMESPACE` to that
namespace. Enable Actions write access to repository contents for release
creation. The `smart-devices-network-api` Docker Hub repository must be publicly
readable and already contain at least one stable semantic-version tag (for
example `1.0.0`).

Run **CI and release** manually on `master` and choose `major`, `minor` or
`patch`. After the checks pass, the workflow finds the highest stable version
tag on Docker Hub, increments it, creates a GitHub release and publishes the
packaged image to Docker Hub under that version and `latest`. Prerelease and
non-version tags are ignored. Pull requests never publish or create releases.
If deployment fails after the release is created, rerun the failed jobs rather
than the entire workflow to retry publishing the same version.

## Create release build and image after release:

```
dotnet build --configuration Release
```

## Docker Image build(manually - no need to trigger after release build):

```
docker build -t smart-devices-network-api .
```

## Docker Image run:

```
docker run -p 9010:8080 smart-devices-network-api
```


## Docker Compose run:

```
docker-compose up -d --build
```

## Code format check:

```
dotnet format --verify-no-change
```

## Code analyzer:

```
dotnet format analyzers --verify-no-changes  
```
