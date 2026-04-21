---
name: commit
description: Smart git commit. Analyze all staged and unstaged changes, write a clear commit message that explains the WHY (not just what), and commit. No chitchat.
---

Make a clean git commit of the current changes.

## Process
1. Run `git status` and `git diff` (both staged and unstaged) in parallel.
2. Run `git log -5 --oneline` to match the repo's commit message style.
3. Analyze the changes. Group them by theme if there are multiple.
4. Stage anything relevant that isn't already staged — but NEVER `git add -A`. Add specific files by name so you don't accidentally commit secrets or noise.
5. Write a commit message:
   - First line: 50-72 chars, explains WHY in the imperative mood
   - Blank line
   - Body (optional): 1-3 bullets on what changed and why, if the first line isn't self-explanatory
6. Commit with a HEREDOC message:
   ```
   git commit -m "$(cat <<'EOF'
   First line here

   Body bullets if needed
   EOF
   )"
   ```
7. Run `git status` after to confirm success.

## Rules
- NEVER commit `.env`, credentials, or anything that looks like a secret. Warn the user if there are any such files in the staged changes.
- NEVER amend — always create new commits unless the user explicitly says to amend.
- NEVER use `--no-verify` or `--no-gpg-sign`.
- If a pre-commit hook fails, diagnose and fix the root cause — don't bypass.

## Don't
- Don't ask what to call it. Just write a good message.
- Don't add "Generated with Claude Code" or any co-author line unless the user has explicitly asked for it.
- Don't push. Commit only. Pushing is a separate decision.
