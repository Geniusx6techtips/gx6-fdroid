#!/usr/bin/env bash
# GX6 F-Droid repo publisher — same steps for every GX6 app, every time.
# Created by GeniusX6 (Adhip Pandey). Free and unlimited.
#
# Usage:
#   ./publish-fdroid.sh [path/to/App-vX.Y.apk ...]
#
# With APK arguments: checks each APK has a changelog for its exact
# versionCode, copies it into fdroid/repo/, rebuilds the signed index.
# With no arguments: just rebuilds the index from APKs already in
# fdroid/repo/ (use after editing metadata/changelogs).
#
# Then upload/commit the changed files it lists to the public
# Geniusx6techtips/gx6-fdroid GitHub repo (GitHub Pages serves it).
# NEVER upload fdroid/config.yml or fdroid/keystore.p12 — they are
# gitignored and this script refuses to list them.
set -euo pipefail
cd "$(dirname "$0")"

REPO_URL="https://geniusx6techtips.github.io/gx6-fdroid/fdroid/repo"
FINGERPRINT="E6FC8ED0E0E34F370472CF085420B2CDE0F9C71BEA15C090D0920928A3148224"
export JAVA_HOME="${JAVA_HOME:-$HOME/workspace/.toolchains/jdk-17.0.21.1+2}"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/workspace/.toolchains/android-sdk}"
export PATH="$JAVA_HOME/bin:$PATH"
AAPT2="$ANDROID_HOME/build-tools/34.0.0/aapt2"
FDROID=".venv/bin/fdroid"

[ -x "$FDROID" ] || { echo "fdroidserver missing. Set up once:"; \
  echo "  python3 -m venv .venv && .venv/bin/pip install fdroidserver segno"; exit 1; }
[ -f fdroid/config.yml ] && [ -f fdroid/keystore.p12 ] || { \
  echo "Repo signing key missing (fdroid/config.yml + fdroid/keystore.p12)."; \
  echo "Restore them from your offline backup — do NOT generate a new key,"; \
  echo "or every user must remove and re-add the repo."; exit 1; }

# 1. New APKs: changelog for the exact versionCode is mandatory.
for apk in "$@"; do
  [ -f "$apk" ] || { echo "Not a file: $apk"; exit 1; }
  badging="$("$AAPT2" dump badging "$apk" | sed -n 1p)"
  pkg="$(echo "$badging" | sed -n "s/^package: name='\([^']*\)'.*/\1/p")"
  code="$(echo "$badging" | sed -n "s/.*versionCode='\([^']*\)'.*/\1/p")"
  ver="$(echo "$badging" | sed -n "s/.*versionName='\([^']*\)'.*/\1/p")"
  [ -n "$pkg" ] && [ -n "$code" ] || { echo "Cannot read package/versionCode: $apk"; exit 1; }
  changelog="fdroid/metadata/$pkg/en-US/changelogs/$code.txt"
  if [ ! -s "$changelog" ]; then
    mkdir -p "$(dirname "$changelog")"
    printf 'TODO: what changed in %s %s (max 500 characters, shown in F-Droid)\n' \
      "$pkg" "$ver" > "$changelog"
    echo "STOP: write the changelog first, then re-run:"
    echo "  $changelog"
    exit 2
  fi
  chars="$(wc -c < "$changelog")"
  [ "$chars" -le 501 ] || { echo "Changelog too long ($chars > 500): $changelog"; exit 1; }
  # Keep CurrentVersion/Code in the metadata yml in step.
  yml="fdroid/metadata/$pkg.yml"
  if [ -f "$yml" ]; then
    sed -i "s/^CurrentVersion:.*/CurrentVersion: '$ver'/" "$yml"
    sed -i "s/^CurrentVersionCode:.*/CurrentVersionCode: $code/" "$yml"
  fi
  cp "$apk" "fdroid/repo/$(basename "$apk")"
  echo "Added $pkg $ver (versionCode $code) + changelog $code.txt"
done

# 2. Rebuild the signed index.
(cd fdroid && "../$FDROID" update --pretty)

# 3. List exactly what to upload to GitHub (never secrets).
MANIFEST=".publish-manifest.txt"
PREV=".publish-manifest.prev.txt"
[ -f "$MANIFEST" ] && cp "$MANIFEST" "$PREV" || : > "$PREV"
find . -type f \
  -not -path './.venv/*' \
  -not -path './fdroid/config.yml' \
  -not -path './fdroid/keystore.p12' \
  -not -name '.publish-manifest*.txt' \
  -not -path './fdroid/tmp/*' \
  -not -path './fdroid/repo/status/*' \
  -print0 | sort -z | xargs -0 sha256sum > "$MANIFEST"
if grep -qE 'config\.yml|keystore' "$MANIFEST"; then
  echo "REFUSING: secret file in upload manifest"; exit 1
fi
echo
echo "== Changed files to upload to Geniusx6techtips/gx6-fdroid =="
changed="$(diff "$PREV" "$MANIFEST" | grep '^[<>]' | sed 's/^[<>] [0-9a-f]*  //' | sort -u || true)"
[ -n "$changed" ] && echo "$changed" || echo "(none)"
echo
echo "Repo URL:    $REPO_URL"
echo "Fingerprint: $FINGERPRINT"
echo "Add-repo:    $REPO_URL?fingerprint=$FINGERPRINT"
echo "Back up fdroid/keystore.p12 + fdroid/config.yml offline in TWO places."
echo "Losing them breaks repo updates for every user."
