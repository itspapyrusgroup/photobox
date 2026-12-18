#!/usr/bin/env bash
# Build app desktop Linux yang kompatibel dengan Ubuntu 22.04, di dalam container Docker Ubuntu 22.04.
#
# Pemakaian (dari folder repo):  bash scripts/build-linux-ubuntu22.sh
# Hasil:                         dist/photobox-linux-ubuntu22-x64-release.tar.gz
#
# Kode disalin ke folder sementara di dalam container, jadi folder build/ dan .dart_tool/ milik build lokal tidak
# tersentuh, dan tidak ada berkas milik root yang tertinggal di repo.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IMAGE="papyrus-photobox-build:ubuntu22"
OUT="$ROOT/dist"
NAME="photobox-linux-ubuntu22-x64-release.tar.gz"
FLUTTER_VERSION="$(grep -oE '"flutter"[[:space:]]*:[[:space:]]*"[^"]+"' "$ROOT/.fvmrc" | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' || true)"
FLUTTER_VERSION="${FLUTTER_VERSION:-3.47.6}"

command -v docker >/dev/null || { echo "docker belum terpasang"; exit 1; }
mkdir -p "$OUT"

echo ">> Menyiapkan image $IMAGE (Flutter $FLUTTER_VERSION). Pertama kali bisa 10-20 menit."
docker build --build-arg FLUTTER_VERSION="$FLUTTER_VERSION" -t "$IMAGE" "$ROOT/scripts/linux-ubuntu22"

GIT_SHA="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)"
if [ -n "$(git -C "$ROOT" status --porcelain --untracked-files=no 2>/dev/null)" ]; then GIT_SHA="$GIT_SHA-ubah"; fi
echo ">> Build di Ubuntu 22.04 (commit $GIT_SHA)"
docker run --rm \
  -e GIT_SHA="$GIT_SHA" \
  -u "$(id -u):$(id -g)" \
  -e HOME=/tmp/home \
  -v "$ROOT":/src:ro \
  -v "$OUT":/out \
  "$IMAGE" bash -euo pipefail -c '
    mkdir -p /tmp/home /tmp/work
    tar -C /src --exclude=./build --exclude=./.dart_tool --exclude=./dist \
        --exclude=./android --exclude=./.fvm -cf - . | tar -C /tmp/work -xf -
    cd /tmp/work
    flutter pub get
    flutter build linux --release --dart-define=GIT_SHA="$GIT_SHA"
    BUNDLE=build/linux/x64/release/bundle
    echo ">> glibc tertinggi yang dibutuhkan:"
    objdump -T "$BUNDLE/papyrusphotobox" "$BUNDLE"/lib/*.so 2>/dev/null \
      | grep -oE "GLIBC_[0-9.]+" | sort -Vu | tail -1 || true
    tar -C "$BUNDLE" -czf /out/'"$NAME"' .
  '

echo ">> Selesai: $OUT/$NAME"
ls -lh "$OUT/$NAME"
