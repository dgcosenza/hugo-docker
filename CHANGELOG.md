# Changelog

All notable changes to `dgcosenza/hugo` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.173.1] - 2026-12-27

### Automated Daily Build
- Verified components: Hugo `0.173.1 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:65fd59c179f2eb90e4879e2ced88ad34fc0bb144c3f8cc055ffddf8842720d1c` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.1] - 2026-12-26

### Automated Daily Build
- Verified components: Hugo `0.173.1 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:22a167617d0a636ab7a596ce202c6745545c8639f8acd0f8c4ee5d165989cfba` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.1] - 2026-12-25

### Automated Daily Build
- Verified components: Hugo `0.173.1 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - There's some important security fixes in this release, especially if you run with untrusted theme(s). The security researchers don't seem to allow their AI agents any Christmas...
  - hugolib: Fix change detection of aggregated dates on rebuilds 6db7f67a @bep #15816
  - segments: Fix OR between multiple include/exclude filters 8fe32d24 @bep #15832
  - tpl: Block access to reflect types in templates a6f3876f @bep
  - config: Block themes from setting restricted config options 635f9282 @bep
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:ccb9558e4d8f8048be363b593f1cbce91d42d2da6893333ae6801c343677c708` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.0] - 2026-12-24

### Automated Daily Build
- Verified components: Hugo `0.173.0 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:fff913d8051413389bf4aaf8723a3a854c4ff38cfb357b703d339f5d95c151fa` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.0] - 2026-12-23

### Automated Daily Build
- Verified components: Hugo `0.173.0 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:fb122a5bf2920d5d6f2941fd03d92289fc5c6180d6d57a89940bfabe3cacf5ca` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
