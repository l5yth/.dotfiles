I am fixing $ARGUMENTS.

Specs for this repository live in the spec tree at `~/.src/l5yth/spec/$org/$repo/`, not at
the project root (global standards, §Specifications and agent instructions). Every
`CLAUDE.md`, `SPEC.md` and `ACCEPTANCE.md` named below means the copy there: read it there,
write it there, and create the entry if this repository has none, all in this task's spec
worktree (`python3 ~/.claude/hooks/worktree.py spec` prints its path). Fall back to the
project's own files only if it keeps them at its root instead.

Every stop below that waits for me (a question, a confirmation, an approval, a sign-off, a choice) reaches me through the question dialog (`AskUserQuestion`), one decision per question.

## Phase 0: Reproduce and locate

Do not fix anything yet. First read `CLAUDE.md`, `SPEC.md`, `ACCEPTANCE.md`, and the guardrails. Then reproduce the bug deterministically: give me the exact command, input, or steps that trigger it, and the observed versus expected behavior. If you cannot reproduce it, stop and tell me what you need; do not patch a bug you cannot trigger.

State which existing SPEC decision or acceptance criterion the buggy behavior violates. If none covers it, say so: the bug exists because the contract was silent there.

## Phase 1: Root cause (diagnose, then classify)

Diagnose to the root cause, not the symptom. State the cause in plain terms and show the evidence. Resist patching the surface; if you are tempted to add a guard around a symptom, that is the signal you have not found the cause.

Classify the bug, because the two kinds are fixed differently:

- Implementation defect: the code is wrong, the spec is right. Proceed.
- Spec defect: the code does what `SPEC.md` says, but the spec is wrong or ambiguous. This is a stop. Amending the contract is my decision, not yours. Present the options and let me choose before any code changes.

I confirm the diagnosis explicitly before you touch code.

## Phase 2: Capture the bug first (regression guard)

Before writing the fix, write the check that captures the bug: a test, an assertion, or an acceptance criterion. It must fail now, against the unfixed code, for the right reason. Show me that it fails.

Append this as a regression line to `ACCEPTANCE.md`, matching the existing format, so this exact defect is covered from now on and cannot quietly return.

## Phase 3: Minimal fix

Make the smallest change that addresses the root cause. No opportunistic refactors, no unrelated cleanup; those drift the change and widen the regression surface.

Name the blast radius: every other caller, module, or behavior that touches the code you are changing. Flag any new risky action the fix introduces and whether an existing deny rule covers it. Apply nothing destructive until I approve.

## Phase 4: Prove no regression

Two conditions, both required:

1. The check from Phase 2 now passes.
2. Every prior acceptance criterion still passes. Run them. The point of a bugfix is that the system is strictly better afterward, never a trade of one defect for another.

## Phase 5: Commit message

Print the suggested commit message now, before the review, with the worktree path next to it (the clone's path when there is no worktree). Do not commit and do not push. The message covers the whole fix, so the PR can go up and Phase 6 can run against it in parallel. Start Phase 6 in the background, then end the turn with the reply that prints the message: the worktree path, then the whole message in a fenced code block. A message kept in your reasoning or in a file is not printed, and a line such as "commit message drafted" never stands in for it.

If the review then finds failures, fix them and print an amended message the same way.

## Phase 6: Independent review

Have a fresh instance review against the amended spec-tree `ACCEPTANCE.md`. A failure is a criterion the change breaks or a claim it makes that is false; a finding beyond what the change claims is a low finding. Report failures verbatim, fix, and re-run. Each round's verdict comes to me before the next round starts. After two failing rounds, stop and give me the failures with three options: narrow the claim, ship as is, or continue. A clean round, or my choice, closes the bug. Use a subagent, or this read-only command (a fresh instance does not see the spec-tree note above, so the path is explicit):

    claude -p "Review this repository strictly against ~/.src/.spec/$org/$repo/$branch/$org/$repo/ACCEPTANCE.md, including the new regression line AND all prior criteria. Confirm the bug is fixed and nothing else regressed. List every failure." \
      --permission-mode default \
      --allowedTools "Read" "Grep" "Glob" "Bash(git ls-files:*)" "Bash(git branch:*)" "Bash(grep:*)" "Bash(wc:*)" "Bash(ls:*)" "Bash(test:*)" "Bash(npm run:*)" "Bash(npm test:*)" "Bash(node --test:*)" "Bash(cargo fmt --check:*)" "Bash(cargo clippy:*)" "Bash(cargo test:*)" "Bash(cargo llvm-cov:*)" "Bash(cargo doc:*)" "Bash(cargo tree:*)" "Bash(reuse lint:*)" \
      --disallowedTools "Edit" "Write" "NotebookEdit"

