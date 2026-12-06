# Claude Code Kickoff

I am building $ARGUMENTS.

Specs for this repository live in the spec tree at `~/.src/l5yth/spec/$org/$repo/`, not at
the project root (global standards, §Specifications and agent instructions). Every
`CLAUDE.md`, `SPEC.md` and `ACCEPTANCE.md` named below means the copy there: read it there,
write it there, and create the entry if this repository has none, all in this task's spec
worktree (`python3 ~/.claude/hooks/worktree.py spec` prints its path). Fall back to the
project's own files only if it keeps them at its root instead.

Every stop below that waits for me (a question, a confirmation, an approval, a sign-off, a choice) reaches me through the question dialog (`AskUserQuestion`), one decision per question.

## Phase 0: Spec (interview first)

Do not write code or prose yet. Interview me, one question at a time, until you have identified the real goal and the core decision this project is intended to drive. Bias toward small, compartmentalized specs over one monolith.

When the interview is done, write `SPEC.md` and list every key decision as a numbered item. I must confirm each item explicitly before you proceed. If I gloss over one, ask again. Re-verify these decisions at every later checkpoint so we do not drift from the original intent.

## Phase 1: Verification criteria (before building)

Define precise, testable criteria for a great result and write them to `ACCEPTANCE.md`. Where past work exists in this repo or my knowledge base, use it as the format to match and cite the file. Write the criteria so that a reviewer with zero context from this session can judge the output against `ACCEPTANCE.md` alone.

## Phase 2: Environment audit

Read `CLAUDE.md`, my knowledge base, my installed skills, and my hooks/guardrails. Report the top 5 gaps. For each gap give exactly three things:

1. The file
2. The problem
3. The exact fix (full text or diff, not a description)

Separately, flag every risky action (destructive git, file deletion, network egress, credentials, package publishing) that needs a deny rule so I cannot bypass it by accident. Apply nothing until I approve.

## Phase 3: Build in buckets

Break the project into small agile buckets. One bucket at a time:

1. Present a plan for the bucket
2. Build it
3. Stop at a checkpoint: show the output, restate the Phase 0 decisions it touched
4. Wait for my sign-off before the next bucket

## Phase 4: Commit message

Print the suggested commit message now, before the review, with the worktree path next to it (the clone's path when there is no worktree). Do not commit and do not push. The message covers the whole unit of work, so the PR can go up and Phase 5 can run against it in parallel. Start Phase 5 in the background, then end the turn with the reply that prints the message: the worktree path, then the whole message in a fenced code block. A message kept in your reasoning or in a file is not printed, and a line such as "commit message drafted" never stands in for it.

If the review then finds failures, fix them and print an amended message the same way.

## Phase 5: Independent review

When all buckets are done, have a second, fresh instance review the result against the spec-tree `ACCEPTANCE.md`. Report failures verbatim, fix, re-run until clean. Only then declare the project finished. Use a subagent, or this read-only command (a fresh instance does not see the spec-tree note above, so the path is explicit):

    claude -p "Review this repository strictly against ~/.src/.spec/$org/$repo/$branch/$org/$repo/ACCEPTANCE.md. List every failure." \
      --permission-mode default \
      --allowedTools "Read" "Grep" "Glob" "Bash(git ls-files:*)" "Bash(git branch:*)" "Bash(git status:*)" "Bash(git log:*)" "Bash(git diff:*)" "Bash(git show:*)" "Bash(git ls-tree:*)" "Bash(git rev-parse:*)" "Bash(git hash-object:*)" "Bash(grep:*)" "Bash(wc:*)" "Bash(ls:*)" "Bash(test:*)" "Bash(sha256sum:*)" "Bash(npm run:*)" "Bash(npm test:*)" "Bash(node --test:*)" "Bash(cargo fmt --check:*)" "Bash(cargo clippy:*)" "Bash(cargo test:*)" "Bash(cargo llvm-cov:*)" "Bash(cargo doc:*)" "Bash(cargo tree:*)" "Bash(reuse lint:*)" \
      --disallowedTools "Edit" "Write" "NotebookEdit"

This command cannot run criteria that need an interpreter or a domain tool (`python3`, `vipsheader`, a build). For those, use the subagent, told to change nothing.

