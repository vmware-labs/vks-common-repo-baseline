# OCI image build — works with Podman/Buildah and Docker (docker build -f Containerfile).
# Baseline placeholder: language variants replace the build stage with real tooling.
#
# Multi-stage: build -> minimal distroless runtime.

# --- build stage (variant replaces this) ---
FROM docker.io/library/alpine:3.25 AS build
WORKDIR /src
COPY . .
# Variant build steps go here, producing an artifact under /out.
RUN mkdir -p /out && echo "replace-with-real-build" > /out/app

# --- runtime stage ---
FROM gcr.io/distroless/static-debian12:nonroot
WORKDIR /
COPY --from=build /out/app /app
USER nonroot:nonroot
ENTRYPOINT ["/app"]
