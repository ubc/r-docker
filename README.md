# A docker image for Rserve

This image can be used to run R remotely using [Rserve](https://www.rforge.net/Rserve/)


```
docker build -t rserve .
```

```
docker run --rm -it -v ${PWD}/.packages:/localdata/packages rserve
```

Packages in `/localdata/packages` (`*.tar.gz`) are installed when the container
starts. The image has no compilers, so packages with C, C++ or Fortran code can't be
installed this way. Add those to the `build` stage of the `Dockerfile`.

## Test

```
docker run --rm -v ${PWD}/tests:/tests:ro rserve Rscript /tests/smoke.R
```

## Release

Push a tag named `<R version>-rserve-<Rserve version>`, e.g. `4.5.0-rserve-1.8.15`.
GitHub Actions then builds, tests and pushes `ubcctlt/rserve:<tag>` to Docker Hub.
A push to `master` updates `ubcctlt/rserve:master`.

`latest` doesn't move by itself, because openwebwork's `docker-compose.dist.yml` uses
it. Once a release has proven itself:

```
docker buildx imagetools create -t ubcctlt/rserve:latest ubcctlt/rserve:<tag>
```

`apt` decides the exact package versions at build time. To pick up security fixes,
rebuild with a new tag, e.g. `4.5.0-rserve-1.8.15-b2`.
