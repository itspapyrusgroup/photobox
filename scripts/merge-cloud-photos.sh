#!/usr/bin/env bash
# Merge branch feat/cloud-photos ke main (repo photobox-app) lewat Pull Request.
#
# Alur: cek kondisi repo -> cek konflik (tanpa mengubah apa pun) -> tes (bila flutter ada)
#       -> buat/pakai PR -> tanya konfirmasi -> merge (merge commit) -> perbarui main lokal.
#
# Pemakaian:
#   scripts/merge-cloud-photos.sh --dry-run     # hanya pemeriksaan, tidak membuat PR / merge
#   scripts/merge-cloud-photos.sh               # buat PR, minta konfirmasi, lalu merge
#   scripts/merge-cloud-photos.sh --yes         # tanpa konfirmasi (hati-hati)
#   scripts/merge-cloud-photos.sh --no-merge    # hanya buat PR
#   scripts/merge-cloud-photos.sh --skip-tests  # lewati flutter analyze/test
#
# Butuh: git, gh (sudah login). flutter/fvm opsional (untuk tes).
set -euo pipefail

SOURCE="feat/cloud-photos"
TARGET="main"
DRY=0; YES=0; NO_MERGE=0; SKIP_TESTS=0
for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    --yes) YES=1 ;;
    --no-merge) NO_MERGE=1 ;;
    --skip-tests) SKIP_TESTS=1 ;;
    -h|--help) sed -n 2,16p "$0"; exit 0 ;;
    *) echo "Argumen tidak dikenal: $a"; exit 2 ;;
  esac
done

say() { printf '\n== %s\n' "$*"; }
die() { printf 'GAGAL: %s\n' "$*" >&2; exit 1; }

cd "$(git rev-parse --show-toplevel)"
command -v gh >/dev/null || die "gh (GitHub CLI) tidak ditemukan"
gh auth status >/dev/null 2>&1 || die "gh belum login (jalankan: gh auth login)"

say "Memeriksa repo"
[ -z "$(git status --porcelain --untracked-files=no)" ] || die "ada perubahan yang belum di-commit; commit/stash dulu"
git fetch -q origin
git rev-parse --verify -q "origin/$SOURCE" >/dev/null || die "origin/$SOURCE tidak ada"
git rev-parse --verify -q "origin/$TARGET" >/dev/null || die "origin/$TARGET tidak ada"

LOCAL_SHA="$(git rev-parse "$SOURCE" 2>/dev/null || true)"
REMOTE_SHA="$(git rev-parse "origin/$SOURCE")"
if [ -n "$LOCAL_SHA" ] && [ "$LOCAL_SHA" != "$REMOTE_SHA" ]; then
  die "$SOURCE lokal ($LOCAL_SHA) berbeda dari origin ($REMOTE_SHA); jalankan git push / git pull dulu"
fi

read -r BEHIND AHEAD < <(git rev-list --left-right --count "origin/$TARGET...origin/$SOURCE")
echo "$SOURCE: $AHEAD commit di depan, $BEHIND commit di belakang $TARGET"
[ "$AHEAD" -gt 0 ] || { echo "Tidak ada yang perlu di-merge."; exit 0; }
echo "Commit yang akan masuk ke $TARGET:"
git log --oneline "origin/$TARGET..origin/$SOURCE" | sed 's/^/  /'
if [ "$BEHIND" -gt 0 ]; then
  echo "Commit di $TARGET yang belum ada di $SOURCE:"
  git log --format='  %h %an: %s' "origin/$SOURCE..origin/$TARGET" | cut -c1-140
fi

say "Cek konflik (simulasi, tidak mengubah apa pun)"
if OUT="$(git merge-tree --write-tree --name-only "origin/$TARGET" "origin/$SOURCE" 2>&1)"; then
  echo "Tidak ada konflik."
else
  echo "$OUT" | sed 's/^/  /'
  die "ada konflik. Selesaikan dulu: git checkout $SOURCE && git merge origin/$TARGET (perbaiki konflik, commit, push), lalu jalankan ulang."
fi

if [ "$SKIP_TESTS" -eq 0 ]; then
  FL=""
  if command -v fvm >/dev/null && [ -d .fvm ]; then FL="fvm flutter"; elif command -v flutter >/dev/null; then FL="flutter"; fi
  if [ -n "$FL" ]; then
    say "Tes pada hasil merge (worktree sementara)"
    TMP="$(mktemp -d)"; trap 'git worktree remove --force "$TMP" >/dev/null 2>&1 || true; rm -rf "$TMP"' EXIT
    git worktree add -q --detach "$TMP" "origin/$TARGET"
    ( cd "$TMP" && git merge -q --no-edit "origin/$SOURCE" && $FL pub get >/dev/null && $FL analyze --no-fatal-infos && $FL test ) \
      || die "analyze/test gagal pada hasil merge"
  else
    echo "(flutter tidak ditemukan; tes dilewati. Jalankan flutter analyze && flutter test sebelum merge.)"
  fi
fi

if [ "$DRY" -eq 1 ]; then say "Dry-run selesai: siap di-merge."; exit 0; fi

say "Pull Request"
PR="$(gh pr list --head "$SOURCE" --base "$TARGET" --state open --json number -q '.[0].number' || true)"
if [ -z "$PR" ]; then
  gh pr create --base "$TARGET" --head "$SOURCE" \
    --title "feat: mode foto cloud (unggah ke BFF/S3) dan perbaikan kamera/keypad" \
    --body "Menggabungkan $SOURCE ke $TARGET.

Commit:
$(git log --oneline "origin/$TARGET..origin/$SOURCE")

🤖 Generated with [Claude Code](https://claude.com/claude-code)"
  PR="$(gh pr list --head "$SOURCE" --base "$TARGET" --state open --json number -q '.[0].number')"
fi
echo "PR #$PR: $(gh pr view "$PR" --json url -q .url)"
[ "$NO_MERGE" -eq 0 ] || { echo "--no-merge: berhenti di PR."; exit 0; }

if [ "$YES" -eq 0 ]; then
  read -r -p "Merge PR #$PR ke $TARGET sekarang? [ketik 'merge' untuk lanjut] " ANS
  [ "$ANS" = "merge" ] || { echo "Dibatalkan."; exit 0; }
fi

say "Merge"
gh pr merge "$PR" --merge
git checkout -q "$TARGET" && git pull -q origin "$TARGET"
echo "Selesai. $TARGET sekarang di $(git rev-parse --short HEAD)."
echo "Catatan: branch $SOURCE tidak dihapus. Hapus manual bila sudah tidak dipakai."
