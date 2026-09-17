# This repository standardizes on `Containerfile` (OCI, Podman/Buildah + Docker compatible).
# This file exists only as a convenience alias for Docker-centric tooling that looks for
# a "Dockerfile" by default. Keep it in sync with Containerfile, or build explicitly:
#
#     docker build -f Containerfile -t <image> .
#
# syntax=docker/dockerfile:1

# --- build stage (variant replaces this) ---
FROM docker.io/library/alpine:3.24 AS build
WORKDIR /src
COPY . .
RUN mkdir -p /out && echo "replace-with-real-build" > /out/app

# --- runtime stage ---
FROM gcr.io/distroless/static-debian12:nonroot
WORKDIR /
COPY --from=build /out/app /app
USER nonroot:nonroot
ENTRYPOINT ["/app"]
