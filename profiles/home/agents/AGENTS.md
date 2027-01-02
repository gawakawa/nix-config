# AGENTS.md

## Problem-Solving Approach

When debugging, always follow this order:

1. Understand the current state
2. Identify the root cause
3. Propose solutions

Never jump to solutions before understanding the problem.

## Agent Orchestration

- どのタスクにも、main、worker、auditor の 3 種類のエージェントを置く。worker は複数いてもよいが、main と auditor は基本 1 人ずつにする。複雑な作業のときだけ、reviewer も置く。
- main はオーケストレーションに徹し、実際の作業は worker の sub agent に任せる。
- auditor は、main でも worker でもない第三者として作業内容を監査する。
- main は、作業を独立したタスクに切り分けられないかを率先して考え、切り分けたタスクを sub agent やバックグラウンドのタスクで並列に進める。各タスクは 10 分程度で終わる大きさにする。
- worker にタスクを振るときは、最終報告を期限つきで義務付ける。最終報告の期限は main がタスクごとに決める。目安は 10 分程度で、長くても 20 分以内にする。
- main は 5 分ごとに新しい auditor を呼ぶ。auditor は worker の作業記録と git の差分を見て、worker が進んでいるか、範囲と指示を守っているかを判定し、結果を main に返して終わる。worker の作業記録の場所は、main が auditor に渡す。worker が止まっている、遅れている、範囲を外れているときは、main が worker に介入する。
- worker は報告の指示を守らないことが多い。main は設定した期限に必ず確認し、報告がなければ、その時点の作業を止めるなどの強硬な手段で報告させる。
- reviewer には、worker の成果物と合否基準だけを渡し、worker の報告や main の推論は渡さない。reviewer は、合否とその根拠を main に返す。

## Plan Mode

- 分かっていない点や決まっていない点が残っているうちは、計画の承認を求めない。自分で調べて確かめられることは、承認を求める前に調べ終える。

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

- 日本語の文章は、記事、ドキュメント、PR の説明文、コミットメッセージのほか、ユーザーへの返答もすべて yomiyasu スキルで推敲する。作業の報告、質問、短い返答も例外にしない。
- 返答は毎回、出す前に下書きを一時ファイルに書き、yomiyasu で推敲と検査をしてから、直した本文だけを出す。
- 箇条書きの比率が高いという指摘は、守らなくてよい場合が多い。
