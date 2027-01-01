# Hugo for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/hugo-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/hugo-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/hugo-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/hugo-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/hugo-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/hugo-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/hugo-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/hugo-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/hugo-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/hugo-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/hugo-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/hugo-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18626/badge)](https://www.bestpractices.dev/projects/18626)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fhugo%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/hugo-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fhugo%2Fsupply-chain.json)](https://github.com/dgcosenza/hugo-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fhugo%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/hugo-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/hugo-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/hugo-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/hugo-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/hugo-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/hugo-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/hugo-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/hugo-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/hugo-docker?label=version&logo=github)](https://github.com/dgcosenza/hugo-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/hugo-docker?label=released&logo=github)](https://github.com/dgcosenza/hugo-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/hugo-docker?logo=github)](https://github.com/dgcosenza/hugo-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/hugo?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/hugo)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/hugo/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/hugo)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/hugo-docker/pkgs/container/hugo)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/hugo-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/gohugoio/hugo/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/hugo-docker?logo=github)](https://github.com/dgcosenza/hugo-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (DevOps, Git & Tooling):** Ultra-fast static website generator (Hugo Extended with Dart Sass and deploy support) for compiling Markdown sites, blogs, and docs in CI or local builds.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Hugo](https://gohugo.io/) (`+withdeploy`) with SHA-256-verified **Dart Sass** and **Git** - providing full modern Hugo Extended-equivalent capabilities (WebP/AVIF image processing, `esbuild` JS/TS bundling, Sass/SCSS via Dart Sass, built-in client-side search, Hugo Modules, `enableGitInfo`, and `hugo deploy`). Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/hugo`](https://hub.docker.com/r/dgcosenza/hugo)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/hugo`](https://github.com/dgcosenza/hugo-docker/pkgs/container/hugo) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/hugo`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/hugo-docker`](https://github.com/dgcosenza/hugo-docker)
- **Upstream Application:** [`gohugoio/hugo`](https://gohugo.io/) (`Apache-2.0`) & [`sass/dart-sass`](https://sass-lang.com/) (`MIT`)

---

## Overview

`dgcosenza/hugo` compiles official tagged releases of Hugo from source with the latest patched Go toolchain (`CGO_ENABLED=0`, `-tags withdeploy`) for `linux/amd64` and `linux/arm64`. Starting in Hugo `v0.170.0`, upstream unified the former *Extended* edition into the single pure-Go binary (with WebP/AVIF via WASM and `esbuild` built in) and standardized on **Dart Sass** for `css.Sass` / `resources.ToCSS` - bundled and SHA-256-verified in this image so Sass/SCSS works out of the box:

- **Rootless & read-only rootfs ready:** Runs as `USER hugo` (`1000:1000`) under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Full asset & git pipeline:** Includes `hugo` (`+withdeploy`), `sass` / `dart-sass` (official standalone glibc release), `git` (pre-configured with `safe.directory=*` and `core.quotepath=false` for Hugo Modules & `enableGitInfo`), `ca-certificates`, and `tzdata`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Hugo | `0.174.0 (+withdeploy)` |
| Dart Sass | `2.3.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 103.3 MB, arm64: 101.1 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/hugo@sha256:ee35a71bb44b98f1a09417a225339e846a48ca3573ca9b77b149654fdce3e61c` |
| GHCR mirror | `ghcr.io/dgcosenza/hugo@sha256:ee35a71bb44b98f1a09417a225339e846a48ca3573ca9b77b149654fdce3e61c` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/hugo@sha256:ee35a71bb44b98f1a09417a225339e846a48ca3573ca9b77b149654fdce3e61c` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (30 upstream-unfixed) |

**Recent upstream changes:**
- This release replaces the library Hugo uses to decode maps into structs, which fixes a class of subtle configuration bugs and makes [content adapters](https://gohugo.io/content-...
- Hugo has used [mapstructure](https://github.com/mitchellh/mapstructure), now archived, to decode configuration, front matter and content adapter pages. We have replaced it with...
- **Performance:** You will mostly notice this in big sites built with [content adapters](https://gohugo.io/content-management/content-adapters/), where every page and resource is...
- **Correctness:** Decoding no longer modifies its input or Hugo's shared defaults. This and related work fixed several bugs, e.g.:
- `markup.asciidocExt.attributes` set for one language ended up in all of them.

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-105437`, `CVE-2026-111760`, `CVE-2026-113351`, `CVE-2026-114466`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374` (+20 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/hugo`), **GHCR** (`ghcr.io/dgcosenza/hugo`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/hugo`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/hugo-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `0.173.0-20261223`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `0.173.0`) | Moving | Latest Debian 13 rebuild of that Hugo release. |
| `latest` | Moving | Latest verified Hugo build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/hugo:0.173.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/hugo:0.173.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/hugo:0.173.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (static SCSS + `enableGitInfo` build & live server `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (static SCSS + `enableGitInfo` build & live server `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Build a Static Site

```bash
docker run --rm \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /cache:uid=1000,gid=1000,size=128m \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -v "$PWD:/src" \
  dgcosenza/hugo:latest --minify
```

### Run Live Development Server

```bash
docker run -d --name hugo-dev \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /cache:uid=1000,gid=1000,size=128m \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -v "$PWD:/src:ro" \
  -p 1313:1313 \
  dgcosenza/hugo:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/hugo-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports, Paths & Environment

| Resource | Details | Purpose |
| --- | --- | --- |
| `1313/tcp` | Live dev server port | Default `hugo server --bind 0.0.0.0 --noBuildLock --renderToMemory` listener (works with `:ro` mounts) |
| `/src` | `WORKDIR`, owner `hugo:hugo` (`1000:1000`) | Mount point for your Hugo site source |
| `/cache` | `HUGO_CACHEDIR=/cache`, `HUGO_RESOURCEDIR=/cache/resources` (`1000:1000`) | Hugo build, module, and generated asset cache (allows mounting `/src:ro` under `--read-only`) |
| `TZ` | Default `Etc/UTC` | Timezone used for post dates and build timestamps |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:1313/"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/hugo-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/hugo:latest

gh attestation verify oci://ghcr.io/dgcosenza/hugo:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/hugo-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/hugo-docker.git
cd hugo-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/hugo:local \
  .

./tests/smoke.sh dgcosenza/hugo:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/hugo-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream applications:** Hugo (`Apache-2.0`) and Dart Sass (`MIT`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/hugo-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Hugo upstream license](https://github.com/gohugoio/hugo/blob/master/LICENSE).
