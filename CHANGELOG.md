# Changelog

All notable changes to `dgcosenza/hugo` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.174.0] - 2027-01-02

### Automated Daily Build
- Verified components: Hugo `0.174.0 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (30 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:0335c4642e6b36bb623cfd4954439884fc080a706b1d25af9faad9f7cd679e19` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.174.0] - 2027-01-01

### Automated Daily Build
- Verified components: Hugo `0.174.0 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - This release replaces the library Hugo uses to decode maps into structs, which fixes a class of subtle configuration bugs and makes [content adapters](https://gohugo.io/content-...
  - Hugo has used [mapstructure](https://github.com/mitchellh/mapstructure), now archived, to decode configuration, front matter and content adapter pages. We have replaced it with...
  - **Performance:** You will mostly notice this in big sites built with [content adapters](https://gohugo.io/content-management/content-adapters/), where every page and resource is...
  - **Correctness:** Decoding no longer modifies its input or Hugo's shared defaults. This and related work fixed several bugs, e.g.:
  - `markup.asciidocExt.attributes` set for one language ended up in all of them.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (30 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:ee35a71bb44b98f1a09417a225339e846a48ca3573ca9b77b149654fdce3e61c` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.2] - 2026-12-31

### Automated Daily Build
- Verified components: Hugo `0.173.2 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (30 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:3f8bfdec8b748ecaeef382aa2cfa7b5e4077181e0e8bfad79cca2c5dd7eaf8af` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.2] - 2026-12-30

### Automated Daily Build
- Verified components: Hugo `0.173.2 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:2477cb06f97f497b3b51baf10d5eddc481b8bfd9bf93dbc35660c85130b8ef7e` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.2] - 2026-12-29

### Automated Daily Build
- Verified components: Hugo `0.173.2 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:efd7bbe0161bb02720c0e25c2895d5b4b4ac64d6ae3ef2177c34bb1a5d5df082` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.2] - 2026-12-28

### Automated Daily Build
- Verified components: Hugo `0.173.2 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:f8de899f6a03fb6847ae2e34ad5826be482ea58e5b26e55e285aeeed88fa2945` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.173.2] - 2026-12-27

### Automated Daily Build
- Verified components: Hugo `0.173.2 (+withdeploy)`, Dart Sass `2.3.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - search: Fix non-deterministic index output with multiple custom fields 3cce39c5 @bep #15811
  - search: Fix unaccented queries, phrase positions and variation selectors 8697de31 @bep
  - search: Fix single character CJK queries 065dce10 @bep
  - search: Don't match quoted phrases across fields 3a39563f @bep #15830
  - search: Ignore soft hyphens and zero-width joiners 5e2a4591 @bep #15810
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (29 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/hugo@sha256:7edf322582fbddd688a35e1ef44a90a2615c97f3d9777be39bf87402464d27f8` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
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
