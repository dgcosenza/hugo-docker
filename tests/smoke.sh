#!/usr/bin/env bash
# Smoke test for dgcosenza/hugo.
# Verifies rootless + read-only + cap_drop ALL execution (uid 1000):
#   1. Hugo (+withdeploy) & Dart Sass versions, git enableGitInfo, Hugo Pipes
#      SCSS/Sass compilation via Dart Sass, and minified static site build.
#   2. Live Hugo dev server (default CMD) under --read-only + HEALTHCHECK healthy.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/hugo:latest}}"
NAME="${NAME:-hugo-smoke}"
SITE_DIR="$(mktemp -d)"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  rm -rf "$SITE_DIR" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify rootless UID 1000, Hugo +withdeploy, Dart Sass SCSS compilation, and git info under --network none --read-only --cap-drop ALL"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /src:uid=1000,gid=1000,size=64m \
  --tmpfs /cache:uid=1000,gid=1000,size=64m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "1000"
    hugo version | grep -q "+withdeploy"
    sass --version
    dart-sass --version

    cd /src
    git init -b main
    git config user.name "Smoke Test"
    git config user.email "smoke@example.invalid"

    cat > hugo.toml <<EOF
baseURL = "https://example.invalid/"
locale = "en-us"
title = "FNX Hugo Smoke"
enableGitInfo = true
disableKinds = ["taxonomy", "term", "RSS", "sitemap"]
EOF

    mkdir -p content assets/scss layouts
    cat > content/_index.md <<EOF
---
title: "Smoke Home"
---
Hello from hardened rootless Hugo!
EOF

    cat > assets/scss/main.scss <<EOF
\$brand: #1d4ed8;
body {
  .hero {
    color: \$brand;
  }
}
EOF

    cat > layouts/home.html <<EOF
<!doctype html>
<html>
<head>
{{- \$style := resources.Get "scss/main.scss" | css.Sass (dict "transpiler" "dartsass") | minify -}}
<style>{{ \$style.Content | safeCSS }}</style>
</head>
<body>
<main class="hero"><h1>{{ .Title }}</h1>{{ .Content }}<span data-git="{{ with .GitInfo }}{{ .AbbreviatedHash }}{{ end }}"></span></main>
</body>
</html>
EOF

    git add .
    git commit -m "init smoke site"
    SHORT_SHA="$(git rev-parse --short HEAD)"

    hugo --minify
    grep -q "Smoke Home" public/index.html
    grep -q "body .hero{color:#1d4ed8}" public/index.html
    grep -q "data-git=\"${SHORT_SHA}\"" public/index.html || grep -q "data-git=${SHORT_SHA}" public/index.html
  '

echo "== 2. Verify live Hugo server + Docker HEALTHCHECK under --read-only --cap-drop ALL"
mkdir -p "$SITE_DIR/content" "$SITE_DIR/assets/scss" "$SITE_DIR/layouts"
cat > "$SITE_DIR/hugo.toml" <<'EOF'
baseURL = "http://localhost:1313/"
locale = "en-us"
title = "FNX Hugo Server Smoke"
disableKinds = ["taxonomy", "term", "RSS", "sitemap"]
EOF
cat > "$SITE_DIR/content/_index.md" <<'EOF'
---
title: "Server Ready"
---
Serving hardened rootless Hugo.
EOF
cat > "$SITE_DIR/assets/scss/main.scss" <<'EOF'
$accent: #16a34a;
main {
  .status {
    color: $accent;
  }
}
EOF
cat > "$SITE_DIR/layouts/home.html" <<'EOF'
<!doctype html>
<html>
<head>
{{- $style := resources.Get "scss/main.scss" | css.Sass (dict "transpiler" "dartsass") | minify -}}
<style>{{ $style.Content | safeCSS }}</style>
</head>
<body><main><p class="status">{{ .Title }}</p></main></body>
</html>
EOF
chmod -R a+rX "$SITE_DIR"

docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "${SITE_DIR}:/src:ro" \
  --tmpfs /cache:uid=1000,gid=1000,size=64m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  "$IMAGE"

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "1000"

BODY="$(docker exec "$NAME" curl -fsS http://127.0.0.1:1313/)"
grep -q "Server Ready" <<< "$BODY"
grep -q "main .status{color:#16a34a}" <<< "$BODY"
echo "Smoke test passed."
