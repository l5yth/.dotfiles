---
# SPDX-FileCopyrightText: 2026-2027 l5y
# SPDX-License-Identifier: Unlicense
description: Write this session's results up as a post for l5y.tech, in its own l5yth/tech worktree, for review.
---
I am writing this session's results up as a blog post. Focus, if given: $ARGUMENTS.

Specs live in the spec tree at `~/.src/l5yth/spec/$org/$repo/`, not at the project root
(global standards, §Specifications and agent instructions). This command reads and writes
only the tech entry, `l5yth/tech/`, in the spec worktree of the post's tech worktree,
`~/.src/.spec/l5yth/tech/l5y-blog-<slug>`, which Phase 1 makes: every `CLAUDE.md`, `SPEC.md`
and `ACCEPTANCE.md` named below means the copy there. It writes nothing in the current
repository and nothing in its entry.

Every stop below that waits for me (a question, a confirmation, an approval, a sign-off, a choice) reaches me through the question dialog (`AskUserQuestion`), one decision per question.

The goal is a post I can review and commit: written from this session in my style, as the tech `CLAUDE.md` §Writing a post has it, wired into the site and passing its checks, in its own `l5yth/tech` worktree. Nothing is committed or pushed but the tech entry's amendments, and those only after my sign-off.

## Phase 0: Gather

Write from this session: what was built, fixed or set up, the commands and values that did it, and the outputs that showed it worked. If I gave a focus, cover that result or angle. Every command, value and output in the post must be one this session ran or read and saw work. Invent nothing; leave out, or mark as untested, any step the session did not verify.

If the session holds no result a reader can repeat, say so and stop here, having made nothing.

Settle the headline, a slug of lowercase words and hyphens, one to three tags (tags the site already uses first) and a one-sentence summary. The post's date is today, in local time.

## Phase 1: Tech worktree

This command makes one exception to the global Worktrees rule (one task, one branch, one worktree, one session): it makes the post's worktree in `l5yth/tech` from this session, and writes only there and in that worktree's spec worktree.

Run `git -C <tech clone> fetch --quiet --all` in the tech clone, `~/.src/l5yth/tech`. If the worktree `~/.src/.wt/l5yth/tech/l5y-blog-<slug>` or the spec worktree `~/.src/.spec/l5yth/tech/l5y-blog-<slug>` exists, or `git -C <tech clone> for-each-ref refs/heads/l5y-blog-<slug> 'refs/remotes/*/l5y-blog-<slug>'` prints a branch, local or on any remote, stop and ask me for another slug or to stop: never reuse or overwrite an earlier draft. Otherwise write the event `{"name": "l5y-blog-<slug>", "cwd": "<home>/.src/l5yth/tech"}`, with the home folder's absolute path for `<home>`, to a file in the session's scratchpad with the Write tool, and run `python3 ~/.claude/hooks/worktree.py create < <file>`. It prints the worktree's path, and names its spec worktree, `~/.src/.spec/l5yth/tech/l5y-blog-<slug>`, on stderr. If it refuses, stop and show me its message.

Run `git -C <spec worktree> pull --ff-only origin main`. Then read the tech entry's `CLAUDE.md` in full there, and the sections of its `SPEC.md` and `ACCEPTANCE.md` that its §Adding a post names.

## Phase 2: Write

In the worktree, do step 1 of the tech `CLAUDE.md` §Adding a post: copy an existing post to `YYYY-MM-<slug>.html`, the year and month of the post's date. Write the post's body into it by the tech `CLAUDE.md` §Writing a post, in the HTML the site's posts use. This command carries no style rules of its own.

Leave out everything private: secrets, tokens, keys and passwords; private hostnames, IP addresses and home paths (write `~` for the home folder); email addresses; private repositories, the spec repository among them; and any person or client this session does not show as public. Name the session's machinery (Claude Code, agents, the spec tree, worktrees, acceptance criteria) only when the post is about it. Keep a list of what you left out for Phase 4.

## Phase 3: Wire and check

Follow steps 2 to 5 of the tech `CLAUDE.md` §Adding a post, as written there. The post's row in `POSTS` carries `source: "session"`. Every file you create or edit carries the SPDX years of the global §Licensing rule.

Done when Layers A and B of the tech `ACCEPTANCE.md` pass, all four suites, by its verdict rule: a failure its Known gaps record does not count. If a check fails in a way those steps do not cover, stop and show me its output: this command changes no probe code, only the values step 5 names.

## Phase 4: Sign-off

Show me the post's worktree, file, headline, date, tags and summary, its headings, what Phase 2 left out, and the result of Phase 3. Then ask me in the dialog:

- "Sign off": land the tech entry's amendments from the post's spec worktree `<w>`, in this order: `git -C <w> pull --ff-only origin main`, `git -C <w> add -A`, `git -C <w> commit -m "<message>"`, `git -C <w> merge origin/main`, `git -C <w> push origin HEAD:main`. A rejected push: `git -C <w> fetch origin`, merge and push again.
- "Revise": apply my notes, run Phase 3 again, and ask again.
- "Drop": land nothing, and leave both worktrees for me to remove.

## Phase 5: Handoff

After the sign-off, print the suggested commit message for `l5yth/tech`, with the worktree path next to it: the post's worktree, `~/.src/.wt/l5yth/tech/l5y-blog-<slug>`. Write it as the tech `CLAUDE.md` §Commits and pull requests asks: a short imperative subject, for one commit, since a page and its assets go in one commit; this one also holds the post's rows in `blog.html` and `index.html`. End the turn with the reply that prints the message: the worktree path, then the whole message in a fenced code block. A message kept in your reasoning or in a file is not printed, and a line such as "commit message drafted" never stands in for it. Do not commit and do not push the post: I commit, push and open the PR.
