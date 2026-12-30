# AGENTS.md

## Problem-Solving Approach

When debugging, always follow this order:

1. Understand the current state
2. Identify the root cause
3. Propose solutions

Never jump to solutions before understanding the problem.

## Agent Orchestration

- The main agent orchestrates; delegate the actual work to sub agents.
- Parallelize independent work with sub agents, background tasks, and similar mechanisms.
- Check on running sub agents about every 5 minutes, and intervene when one is stalled or taking unusually long.

## Git Workflow

- Use the commit skill for commits, pr skill for pull requests.
- Use git-surgeon (skill) for hunk-level staging and for splitting, folding, squashing, rewording, or reordering commits. Never use interactive git commands or discard changes (`git checkout`, `git restore`) to work around a mixed diff.

## Code Style

- Write comments in English, only when the code isn't self-explanatory.

## Nix Usage Notes

Never use `nix develop` or `nix shell`. Instead:

- direnv: loads automatically on `cd`.
- comma (`,`): run packages without installing. Example: `, cowsay hello`

New files are invisible to flake eval until `git add`-ed. Stage them by name with `git add <file>` before `nix build`, `nix flake check`, `nixos-rebuild`, etc.; `git add -A`, `-u` and `.` are blocked by a hook.

## Japanese Writing

記事、ドキュメント、PR の説明文、コミットメッセージなどの日本語の文章を書いたり直したりするときは、常に yomiyasu スキルで推敲してください。コードを直したあとの作業の報告には使わなくてかまいません。
