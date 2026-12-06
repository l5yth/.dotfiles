I am adding $ARGUMENTS.

Specs for this repository live in the spec tree at `~/.src/l5yth/spec/$org/$repo/`, not at
the project root (global standards, §Specifications and agent instructions). Every
`CLAUDE.md`, `SPEC.md` and `ACCEPTANCE.md` named below means the copy there: read it there,
write it there, and create the entry if this repository has none, all in this task's spec
worktree (`python3 ~/.claude/hooks/worktree.py spec` prints its path). Fall back to the
project's own files only if it keeps them at its root instead.

Every stop below that waits for me (a question, a confirmation, an approval, a sign-off, a choice) reaches me through the question dialog (`AskUserQuestion`), one decision per question.

## Phase 0: Load the existing structure

Do not write code, prose, or questions yet. First read `CLAUDE.md`, `SPEC.md`, `ACCEPTANCE.md`, the installed skills, and the hooks/guardrails. Tell me back, in a few lines:

- Which existing SPEC decisions this feature is most likely to touch or strain
- Which existing acceptance criteria could regress
- Which modules or files the feature will integrate with

If you cannot find one of these files, stop and say so rather than guessing.

## Phase 1: Scoped spec (interview, then conflict check)

Interview me one question at a time to find the real goal of this feature and the core decision it drives. Keep it compartmentalized; resist scope creep into a second feature.

Then run a conflict check. For each existing SPEC decision the feature touches, state whether the feature is consistent with it, extends it, or contradicts it. A contradiction is a stop: name it and make me choose to amend the original decision or change the feature. Do not silently override anything.

When settled, append a `## Feature: <name>` section to `SPEC.md` with the new decisions numbered. I confirm each explicitly before you proceed.

## Phase 2: Acceptance (amend, do not replace)

Append the feature's acceptance criteria to `ACCEPTANCE.md` under the same heading. Write them so a reviewer with zero context from this session can judge the feature against the file alone, matching the format of the existing criteria.

Add one explicit regression line: the existing acceptance criteria must still pass after this feature lands. Name any that are at risk.

## Phase 3: Environment delta

Do not re-audit the whole project. Report only what this feature changes:

- Any new risky action it introduces (new network egress, new credentials, new destructive path, new dependency or publish step) and whether an existing deny rule already covers it
- For each gap, give the file, the problem, and the exact fix (full text or diff)

Apply nothing until I approve.

## Phase 4: Build in buckets

Break the feature into small agile buckets. One at a time:

1. Present a plan for the bucket
2. Build it
3. Checkpoint: show the output, restate which SPEC decisions (old and new) it touched
4. Wait for my sign-off before the next bucket

## Phase 5: Commit message

Print the suggested commit message now, before the review, with the worktree path next to it (the clone's path when there is no worktree). Do not commit and do not push. The message covers the whole unit of work, so the PR can go up and Phase 6 can run against it in parallel. Start Phase 6 in the background, then end the turn with the reply that prints the message: the worktree path, then the whole message in a fenced code block. A message kept in your reasoning or in a file is not printed, and a line such as "commit message drafted" never stands in for it.

If the review then finds failures, fix them and print an amended message the same way.

## Phase 6: Independent review

When the feature is done, have a fresh instance review against the amended spec-tree `ACCEPTANCE.md`. It must confirm both the new criteria and no regression in the old ones. Report failures verbatim, fix, re-run until clean. Only then is the feature done. Use a subagent, or this read-only command (a fresh instance does not see the spec-tree note above, so the path is explicit):

    claude -p "Review this repository strictly against ~/.src/.spec/$org/$repo/$branch/$org/$repo/ACCEPTANCE.md, including the new feature section AND the prior criteria. List every failure." \
      --permission-mode default \
      --allowedTools "Read" "Grep" "Glob" "Bash(git ls-files:*)" "Bash(git branch:*)" "Bash(grep:*)" "Bash(wc:*)" "Bash(ls:*)" "Bash(test:*)" "Bash(npm run:*)" "Bash(npm test:*)" "Bash(node --test:*)" "Bash(cargo fmt --check:*)" "Bash(cargo clippy:*)" "Bash(cargo test:*)" "Bash(cargo llvm-cov:*)" "Bash(cargo doc:*)" "Bash(cargo tree:*)" "Bash(reuse lint:*)" \
      --disallowedTools "Edit" "Write" "NotebookEdit"

