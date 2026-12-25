#!/usr/bin/env bash
# Usage: ./push.sh https://github.com/<you>/g1715v5-uboot-build.git
set -euo pipefail

REPO_URL="${1:?pass target GitHub repo URL as argument}"
cd "$(dirname "$0")"

if [[ ! -d .git ]]; then
  git init -b main
  git remote add origin "$REPO_URL"
else
  git remote set-url origin "$REPO_URL"
fi

git add .github/workflows/build-g1715v5-uboot.yml g1715v5-port.patch
git commit -m "Add ZTE/CMCC G1715V5 ZWRT U-Boot build profile and workflow" || true
git fetch origin main || true
git rebase origin/main || true
git push -u origin main
echo "Pushed. GitHub Actions build should start automatically."
