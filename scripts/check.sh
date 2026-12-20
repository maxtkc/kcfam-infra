#!/bin/sh
# Renders every home/<dir>; run by the pre-commit hook. Without age.key the
# ksops generators cannot decrypt, so the render is skipped.
set -e
cd "$(dirname "$0")/.."

if [ ! -f age.key ]; then
  echo "check: no age.key, skipping the render" >&2
  exit 0
fi
for dir in home/*/; do
  [ -f "$dir/kustomization.yaml" ] || continue
  SOPS_AGE_KEY_FILE="$PWD/age.key" \
    kustomize build --enable-alpha-plugins --enable-exec "$dir" >/dev/null
done
