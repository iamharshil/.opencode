---
description: Plan and execute independent work in parallel using isolated Git worktrees
agent: poteto-agent
---

Own this task end to end using the senior-engineer workflow.

User's goal:
$ARGUMENTS

Before editing, inspect repository instructions, current changes, affected code, callers, tests, fixtures, configuration, exports, dependencies, and compatibility risks. Write a concrete plan that states the overall goal and motive, then break it into small independently verifiable tasks. For each task, identify its owner, scope and exclusions, why it matters, approach, paths, dependencies, expected result, and exact tests or evidence.

Run independent tasks concurrently. For each coding task in a Git repository, create a distinct OpenCode-managed worktree before dispatch. Give the worker the absolute path and require every read, edit, shell command, and test to stay in that worktree. Use a read-only investigation in parallel when useful. Do not overlap write scopes. Include the overall goal and motive, task objective, approach, constraints, allowed scope, dependencies, deliverables, and exact verification in every worker brief.

Wait for workers to finish. Review each diff and its evidence yourself. Integrate only accepted results without overwriting unrelated user changes. Resolve conflicts deliberately and run relevant combined tests. Do not claim checks that were not run. Keep worktrees until reviewed and integrated; remove only worktrees created for this task after confirming they contain no unintegrated changes. Never force-remove a changed worktree.

If the project is not a Git repository, worktree creation fails, or a worker cannot target its worktree reliably, say so and use read-only parallel investigation or work sequentially in the main checkout. Do not fake isolation. For a small task, delegate only useful independent work and keep the change minimal. Workers must not merge, push, deploy, or perform destructive cleanup.

Report the completed plan, changed paths, tests actually run, skipped checks, and remaining risks.
