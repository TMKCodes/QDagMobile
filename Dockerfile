# syntax=docker/dockerfile:1
# The web wallet and its bridge to a node. See docs/WEB.md.

# Both build stages run on the builder's own processor, since their results are the app, which is
# the same everywhere, and a program that Go can build for any other.
FROM --platform=$BUILDPLATFORM ubuntu:24.04 AS app
# The same as in .github/workflows/release.yml.
ARG FLUTTER_VERSION=3.47.5
ARG FLUTTER_COMMIT=6a19cca56475dbfba1478ee68d7bd0c2ef891da1
RUN apt-get update -q \
  && apt-get install -qy --no-install-recommends ca-certificates curl git unzip xz-utils \
  && rm -rf /var/lib/apt/lists/*
RUN git clone -q -c advice.detachedHead=false --depth 1 -b "$FLUTTER_VERSION" \
    https://github.com/flutter/flutter.git /flutter \
  && [ "$(git -C /flutter rev-parse HEAD)" = "$FLUTTER_COMMIT" ] \
  && /flutter/bin/flutter config --no-analytics > /dev/null \
  && /flutter/bin/flutter precache --web
ENV PATH="/flutter/bin:$PATH"
WORKDIR /src
COPY . .
RUN --mount=type=cache,target=/root/.pub-cache \
  flutter pub get --enforce-lockfile \
  && flutter build web --release --no-pub --no-web-resources-cdn \
  && cp LICENSE build/web/

FROM --platform=$BUILDPLATFORM golang:1.27 AS bridge
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY bridge/go.mod bridge/go.sum ./
RUN go mod download
COPY bridge .
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH \
  go build -trimpath -ldflags="-s -w" -o /bridge .

# Holds nothing but the two, and does not run as root.
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=bridge /bridge /bridge
COPY --from=app /src/build/web /web
EXPOSE 8099
ENTRYPOINT ["/bridge", "-listen", "0.0.0.0:8099", "-web", "/web"]
