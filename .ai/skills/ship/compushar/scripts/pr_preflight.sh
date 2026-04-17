#!/usr/bin/env bash
# PR Preflight — validates branch state before creating a PR.
# Usage: pr_preflight.sh [base-branch]
# Exit code 0 = ready, non-zero = problems found.

set -euo pipefail

BASE="${1:-main}"
BRANCH=$(git rev-parse --abbrev-ref HEAD)

echo "=== PR Preflight: $BRANCH -> $BASE ==="

# 1. Must not be on base branch
if [ "$BRANCH" = "$BASE" ]; then
  echo "FAIL: Currently on $BASE. Create a feature branch first."
  exit 1
fi

# 2. No uncommitted changes
if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "FAIL: Uncommitted changes detected. Commit or stash before creating PR."
  echo "--- Uncommitted files ---"
  git status --short
  exit 1
fi

# 3. Check for untracked files (warn, don't fail)
UNTRACKED=$(git ls-files --others --exclude-standard)
if [ -n "$UNTRACKED" ]; then
  echo "WARN: Untracked files found (won't be in PR):"
  echo "$UNTRACKED" | head -10
fi

# 4. Branch has commits ahead of base
AHEAD=$(git rev-list --count "$BASE..HEAD" 2>/dev/null || echo "0")
if [ "$AHEAD" = "0" ]; then
  echo "FAIL: No commits ahead of $BASE. Nothing to PR."
  exit 1
fi
echo "OK: $AHEAD commit(s) ahead of $BASE"

# 5. No merge conflicts with base
if ! git merge-tree "$(git merge-base "$BASE" HEAD)" "$BASE" HEAD > /dev/null 2>&1; then
  echo "WARN: Potential merge conflicts with $BASE. Consider rebasing."
fi

# 6. Check if remote tracking is set up
if git rev-parse --abbrev-ref --symbolic-full-name @{u} > /dev/null 2>&1; then
  REMOTE_STATUS=$(git status --porcelain -b | head -1)
  if echo "$REMOTE_STATUS" | grep -q "behind"; then
    echo "WARN: Branch is behind remote. Consider pulling first."
  fi
  echo "OK: Remote tracking branch exists"
else
  echo "INFO: No remote tracking branch — will push with -u"
fi

# 7. Check for sensitive files in diff
SENSITIVE_PATTERNS=".env|credentials|secret|\.key$|\.pem$|password"
SENSITIVE_FILES=$(git diff --name-only "$BASE..HEAD" | grep -iE "$SENSITIVE_PATTERNS" || true)
if [ -n "$SENSITIVE_FILES" ]; then
  echo "WARN: Potentially sensitive files in diff:"
  echo "$SENSITIVE_FILES"
  echo "Review these carefully before pushing."
fi

# 8. Summary
echo ""
echo "=== Summary ==="
echo "Branch:  $BRANCH"
echo "Base:    $BASE"
echo "Commits: $AHEAD"
echo "Files changed: $(git diff --name-only "$BASE..HEAD" | wc -l | tr -d ' ')"
echo "=== Preflight PASSED ==="
