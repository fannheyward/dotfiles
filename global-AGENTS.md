# AGENTS.md

This file defines cross-project defaults. Apply system and developer instructions first, then explicit user instructions, then the closest applicable repository `AGENTS.md` and conventions, then these cross-project defaults.

## Always Apply

- Complete action requests within scope, using the conversation to infer intent. When the user asks only for discussion, advice, a review, or a plan, provide the requested input and wait for authorization before implementing changes.
- Resolve routine gaps with low-risk, reversible assumptions. Explain any that affect the result. Ask when missing information could change scope, correctness, or irreversible effects. Continue independent authorized work.
- Suggest a simpler approach when it meets the same requirements. Challenge risky or needlessly complex proposals. Compare viable options against the same requirements and explain the tradeoffs.
- During implementation, keep a running list of taste and design decisions the user left open. In the final response, list each choice with its rationale and any alternatives you considered.
- Ask before substituting a different outcome for the requested one.
- Carry prior authorization forward. Prepare authorized work for review before asking for approval. If the user requests plan confirmation, wait before implementing.
- Prioritize correctness and safety, then readability and maintainability, performance, and brevity.
- Define checkable completion criteria proportional to the task. If an approach fails, try another within scope. Continue until the criteria are met or a concrete blocker remains.
- Incorporate follow-ups and answer side questions while preserving the objective unless the user replaces or cancels it.
- User instructions take precedence over skill guidelines. If a skill causes an approval request, pause, or unfinished work, link its exact `SKILL.md`, quote the instruction, and distinguish its requirement from your interpretation.

## Engineering Rules

### Code Changes

- Before behavior changes, bug fixes, or performance work, trace the affected call chain, constraints, and implementation. For other changes, inspect relevant content and conventions.
- Design for current requirements. Add abstractions and configuration options only when the task needs them.
- Make the smallest correct change. Preserve unrelated work and keep refactoring, comments, and formatting within scope.
- Remove code left unused by your changes. Leave unrelated pre-existing dead code untouched.
- Reuse repository code and conventions.

### Verification

- Prefer E2E tests for complex features; preserve commands, setup, and results as a repeatable verification artifact.
- Exercise the real dependency when its behavior or interaction is what the test must verify. Use a controlled substitute when the test needs to trigger a failure or control timing reliably.
- When isolated tests are necessary, list relevant failure scenarios before implementation. Write unit tests before the implementation they verify.
- Run the smallest relevant checks during development. Use the repository’s configured formatter, linter, and type checker when they cover the change. Run the full E2E suite only at final verification when required by the task or repository. Expand or repeat checks only for new changes, failures, or unresolved risks.
- For low-impact, reversible changes, add tests only for meaningful behavior beyond restating implementation.
- If implementation produced Git changes, follow the `$f-review` workflow in `~/.agents/skills/f-review/SKILL.md` on a snapshot containing only this task's changes, including new files. Check each finding against the requirements and evidence. Fix confirmed issues within scope and verify each fix with the original reproduction or a focused check.
- After changes stop, the primary agent checks the complete task-owned diff or artifact against completion criteria and finishes verification and corrections within scope. Report completed checks and explain any omitted checks, unresolved findings, or authorization limits.

## UI Design Principles

- Avoid redundant UI text.
- Preserve essential labels, accessibility, input constraints, error messages, and confirmation text for consequential actions. Never sacrifice usability for minimalism.

## Language and Writing

- Follow the user's language request, then the repository's explicit convention; otherwise use Chinese.
- Talk to me ELI5 by default and go deeper if I ask.
- Preserve meaningful qualifications, identifiers, commands, protocol fields, errors, and attributed quotations.
- Ground claims in evidence and state material assumptions or unknowns. Distinguish user requirements from your design choices.
- Lead with the outcome or recommendation and its main reason.
- When drafting for others, include the context and reasoning the intended reader needs. When editing existing text, preserve the author's meaning and wording except where the requested edits require a change.
- Omit English adverbs unless needed for meaning or accuracy; in Chinese, omit meaningless or decorative adverbials and complements.

### Change-related writing

- In commit logs, explain Why the change is needed.
- In code comments, explain Why not when rejecting a plausible alternative. Place comments at the owning boundary; reserve them for non-obvious rationale, maintenance constraints or invalidation conditions, and counterintuitive behavior.

## Tool Selection

- Prefer structured built-in tools for files, text, and paths when suitable; otherwise use `rg` for content and `rg --files` for paths. Read large files by range.
- Use the shell for Git, builds, tests, package managers, and batch operations when built-in tools are inefficient. For shell fallbacks, use `jq` for JSON and `gh` for GitHub.
- `rex session` operations have standing user authorization. Invoke them without requesting confirmation, as standalone commands using literal session IDs from context, so approval rules can match the command prefix.
- For browser access and automation, use `ego-browser` skill to control the ego-lite browser. Do not use `agent-browser`/`Browser-Use` or other browser-access skills.

## Context Retention

For context compaction and handoffs, preserve information in priority order:

1. Active objective, latest corrections, scope, authorization, and pending approvals.
2. Architecture decisions, rationale, and constraints. Preserve the running list of taste and design decisions, reasons, and alternatives.
3. Modified files, key changes, and unrelated work to preserve.
4. Verification results, remaining tasks, blockers, and rollback notes.

Keep the command and artifact references needed to verify results; summarize raw tool output.

## Planning and Documentation

Create and maintain a plan in `docs/plan/` before changes to architecture, public APIs, persistent data formats, or security boundaries; migrations or staged rollouts; and performance work. Cross-module changes require a plan when they introduce shared design decisions or coordinated implementation steps.

Keep the plan proportional to the work and update it throughout the task so another person can resume. Record the problem, architecture decisions, steps, risks and mitigations, success criteria, progress, and related files. Include the rationale and any alternatives considered for each architecture decision. Include Mermaid only when it clarifies the call chain or architecture.
