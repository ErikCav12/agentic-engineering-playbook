---
name: compushar
description: "Commit, push, and create/update a pull request in one command. Use when the user says /compushar, 'create a PR', 'push and PR', 'ship this', 'open a pull request', or wants to go from local changes to a GitHub PR. Handles the full commit-push-PR pipeline with preflight safety checks. Also triggers on 'update the PR' when changes need pushing to an existing PR branch."
---

# Compushar

Commit, push, and create (or update) a GitHub pull request. One command, safe defaults.

**Usage:** `/compushar [message]` — optional message used as commit message and PR title hint.

## Workflow

### Step 1: Preflight

Run the preflight script to validate branch state:

```bash
bash ~/.claude/skills/compushar/scripts/pr_preflight.sh main
```

If preflight fails, fix the issue before proceeding. Common fixes:
- **On main** — create a branch: `git checkout -b feat/descriptive-name`
- **Uncommitted changes** — proceed to Step 2 (commit them)
- **No commits ahead** — nothing to PR, inform the user

If the base branch is not `main` (e.g. `develop`), pass it as the argument.

### Step 2: Commit (if needed)

Only commit if there are staged or unstaged changes. Skip if all changes are already committed.

1. Run `git status` (never use `-uall`) and `git diff` to see changes
2. Run `git log --oneline -5` to match existing commit message style
3. Stage specific files by name — never `git add -A` or `git add .`
4. Never stage files matching: `.env*`, `credentials*`, `*secret*`, `*.key`, `*.pem`
5. Write a conventional commit message (`feat:`, `fix:`, `chore:`, `refactor:`, `docs:`, `test:`)
6. Commit using HEREDOC format:

```bash
git commit -m "$(cat <<'EOF'
feat: short description of what changed

Optional body explaining why, not what.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
EOF
)"
```

**If a pre-commit hook fails:** fix the issue, re-stage, create a NEW commit. Never `--amend` after a hook failure (the commit didn't happen — amend would modify the previous commit).

### Step 3: Push

```bash
git push -u origin "$(git rev-parse --abbrev-ref HEAD)"
```

If push is rejected (remote has new commits), inform the user and suggest `git pull --rebase`.

### Step 4: Create or Update PR

Check if a PR already exists for this branch:

```bash
gh pr view --json number,title,url 2>/dev/null
```

**If PR exists** — the push in Step 3 already updated it. Print the PR URL and summarise what was pushed.

**If no PR exists** — create one:

1. Analyse ALL commits on the branch (not just the latest): `git log main..HEAD --oneline`
2. Read `git diff main...HEAD` to understand the full change set
3. Write the PR title and body following the rules below, then create with `gh pr create`
4. Print the PR URL

#### Writing the PR (Google CL Description Standard)

The PR description is a **permanent public record** of what changed and why. Future developers will search version control history to find and understand this change — write for them.

**Title (first line):**
- Imperative mood: "Add batch export endpoint" not "Added batch export" or "Adding batch export"
- Under 70 characters
- Must stand alone — a reader should understand the change without opening the diff
- No vague titles: ~~"Fix bug"~~, ~~"Update code"~~, ~~"Phase 1"~~, ~~"Add convenience functions"~~

**Body structure:**
- **What** changed — a concise summary of the actual changes (bullet points)
- **Why** this change was made — the problem, motivation, or context
- **How** the approach was chosen (only when non-obvious or when alternatives were considered)
- Acknowledge any known shortcomings or follow-up work needed
- Include relevant context inline — don't rely solely on external links (they go stale)

**Template:**

```bash
gh pr create --title "Imperative title under 70 chars" --body "$(cat <<'EOF'
## Summary
< 1-3 bullet points: what changed >

## Why
< The problem or motivation — not just "because it was needed" >

## Notes
< Optional: trade-offs, known limitations, follow-up needed >

## Test plan
- [ ] How to verify this works

Generated with [Claude Code](https://claude.com/claude-code)
EOF
)"
```

**Before submitting:** re-read the title and body to check they still accurately reflect what the PR accomplishes — scope often shifts during implementation.

### Step 5: Verify

```bash
git status
gh pr view --json number,title,url,statusCheckRollup
```

Report the PR URL and any CI status.

## Safety Rules

- Never force push (`--force`, `--force-with-lease`) unless the user explicitly asks
- Never push to `main` or `master` directly — warn and refuse
- Never skip hooks (`--no-verify`)
- Never amend published commits without explicit user request
- If the branch has already been merged, warn and stop
- Check for secrets in diff before pushing (preflight script handles this)

## Arguments

`$ARGUMENTS` — used as commit message hint. If empty, derive from the diff.
