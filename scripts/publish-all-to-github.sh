#!/usr/bin/env bash
set -euo pipefail

VISIBILITY="public"
OWNER=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --visibility)
      VISIBILITY="${2:-}"
      shift 2
      ;;
    --owner)
      OWNER="${2:-}"
      shift 2
      ;;
    -h|--help)
      echo "Usage: $0 [--visibility public|private] [--owner <github-user-or-org>]"
      exit 0
      ;;
    *)
      echo "Unknown argument: $1"
      exit 1
      ;;
  esac
done

if [[ "$VISIBILITY" != "public" && "$VISIBILITY" != "private" ]]; then
  echo "[ERROR] --visibility must be 'public' or 'private'"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "[ERROR] GitHub CLI (gh) is not installed. Install it first: https://cli.github.com/"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "[ERROR] Not authenticated with GitHub CLI. Run: gh auth login"
  exit 1
fi

if [[ -z "$OWNER" ]]; then
  OWNER="$(gh api user --jq .login)"
fi

PARENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
REPOS=(
  "antigravity-voiceover-creating"
  "antigravity-video-creating"
  "antigravity-video-editing"
  "antigravity-design-automation"
  "antigravity-google-workspace"
  "antigravity-dev-tools"
  "antigravity-stack"
)

for repo in "${REPOS[@]}"; do
  repo_path="${PARENT_DIR}/${repo}"
  if [[ ! -d "${repo_path}/.git" ]]; then
    echo "[SKIP] ${repo} is not a git repository at ${repo_path}"
    continue
  fi

  echo "=== Publishing ${OWNER}/${repo} (${VISIBILITY}) ==="
  if gh repo view "${OWNER}/${repo}" >/dev/null 2>&1; then
    echo "[INFO] Repo ${OWNER}/${repo} already exists on GitHub."
    if ! git -C "$repo_path" remote get-url origin >/dev/null 2>&1; then
      git -C "$repo_path" remote add origin "https://github.com/${OWNER}/${repo}.git"
    fi
    git -C "$repo_path" push -u origin main
  else
    gh repo create "${OWNER}/${repo}" "--${VISIBILITY}" --source="$repo_path" --remote=origin --push
  fi
done

echo ""
echo "All repositories processed for ${OWNER}."
