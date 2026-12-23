# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50
ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG HUGO_VERSION=0.173.0
ARG DART_SASS_VERSION=2.3.0
ARG DART_SASS_SHA256_AMD64=984ea3cd59de90485452afba0676abcce7e7bc218c37257c81271fa7e34cd268
ARG DART_SASS_SHA256_ARM64=18766acee2d07ad02a60177740948d075284c44d9b94bf37eff25a261f6d6e79

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/hugo-docker"

# ---- Stage 1: compile Hugo (+withdeploy) from official source & verify Dart Sass ----
FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG HUGO_VERSION
ARG DART_SASS_VERSION
ARG DART_SASS_SHA256_AMD64
ARG DART_SASS_SHA256_ARM64
ARG IMAGE_CREATED=""
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

RUN set -eux; \
    git clone --depth 1 --branch "v${HUGO_VERSION}" https://github.com/gohugoio/hugo.git /src; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -tags withdeploy \
            -ldflags="-s -w -X github.com/gohugoio/hugo/common/hugo.buildDate=${IMAGE_CREATED} -X github.com/gohugoio/hugo/common/hugo.vendorInfo=fnxlabs" \
            -o /out/hugo .; \
    case "${TARGETARCH}" in \
        amd64) DART_ARCH="x64";   DART_SHA="${DART_SASS_SHA256_AMD64}" ;; \
        arm64) DART_ARCH="arm64"; DART_SHA="${DART_SASS_SHA256_ARM64}" ;; \
        *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fsSL --retry 3 \
        "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-${DART_ARCH}.tar.gz" \
        -o /tmp/dart-sass.tar.gz; \
    printf '%s  /tmp/dart-sass.tar.gz\n' "${DART_SHA}" | sha256sum -c -; \
    tar -xzf /tmp/dart-sass.tar.gz -C /out; \
    rm -f /tmp/dart-sass.tar.gz; \
    install -d /opt/notices; \
    install -m 0644 /src/LICENSE /opt/notices/HUGO-LICENSE; \
    install -m 0644 /out/dart-sass/src/LICENSE /opt/notices/DART-SASS-LICENSE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    git config --system --add safe.directory '*'; \
    git config --system core.quotepath false; \
    groupadd --gid 1000 hugo; \
    useradd --uid 1000 --gid 1000 --home-dir /home/hugo --create-home --shell /usr/sbin/nologin hugo; \
    install -d -o hugo -g hugo -m 0755 /src; \
    install -d -o hugo -g hugo -m 0750 /cache

COPY --from=builder /out/hugo /usr/local/bin/hugo
COPY --from=builder /out/dart-sass/ /usr/local/lib/dart-sass/
COPY --from=builder /opt/notices/ /usr/share/doc/hugo-notices/

RUN set -eux; \
    ln -sf /usr/local/lib/dart-sass/sass /usr/local/bin/sass; \
    ln -sf /usr/local/lib/dart-sass/sass /usr/local/bin/dart-sass; \
    if ldd /usr/local/lib/dart-sass/src/dart | grep 'not found'; then exit 1; fi; \
    /usr/local/bin/hugo version; \
    /usr/local/bin/sass --version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG HUGO_VERSION
ARG DART_SASS_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    HUGO_CACHEDIR=/cache \
    HUGO_RESOURCEDIR=/cache/resources

WORKDIR /src
EXPOSE 1313/tcp

USER hugo

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:1313/"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/hugo"]
CMD ["server", "--bind", "0.0.0.0", "--noBuildLock", "--renderToMemory"]

LABEL org.opencontainers.image.title="Hugo (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Hugo static site generator (+withdeploy & Dart Sass) compiled from official Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/hugo" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${HUGO_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="Apache-2.0 AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.hugo.upstream_version="${HUGO_VERSION}" \
      io.github.dgcosenza.dart_sass.version="${DART_SASS_VERSION}"
