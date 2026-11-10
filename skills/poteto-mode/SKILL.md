---
name: poteto-mode
description: A rigorous, concise engineering workflow for coding tasks. Routes implementation, debugging, design, review, and verification through the included pstack playbooks and skills.
---

# Poteto mode for OpenCode

Use this skill at the start of substantial engineering work. Read the relevant playbook under `playbooks/` and any named supporting skills under `../<skill-id>/SKILL.md`. Keep the playbook's sequence, but translate its tooling to OpenCode. OpenCode uses the `subagent` tool for child agents and the `skill` tool to load skills. Track steps in the session's plan or task list when available. If a named tool or Cursor-only feature is unavailable, skip only that step and state why.

## Working rules

- Find the smallest complete change. Prefer existing patterns and remove unnecessary complexity.
- Before editing, inspect the touched code, callers, tests, fixtures, configuration, and exports. Check compatibility and data-safety risks.
- For bugs, search every caller first and fix the shared root cause.
- For nontrivial changes, add a small behavior-focused test or assert-based check.
- Verify the actual result before reporting completion. Never claim checks you did not run.
- Delegate only when it materially improves coverage. Use OpenCode's `subagent` tool with `general` for implementation help or `explore` for read-only investigation. Review delegated work yourself.
- Ask only for genuine product or preference decisions. Resolve observable questions by inspecting or testing.
- Keep prose concise and concrete. Say what was skipped and what remains unverified.

## OpenCode compatibility

This is a skill bundle, not a native OpenCode plugin. Cursor Automations, Bugbot, `/loop`, Cursor cloud agents, and Cursor-specific model slugs are not available here. Do not invoke them. Use OpenCode subagents when useful, but do not assume Cursor's custom subagent types, model routing, or background behavior. Use the current session model unless a model is explicitly configured and available.

Several playbooks describe Cursor-specific workflows. Adapt the useful engineering steps to OpenCode and skip only unavailable integrations. For GitHub operations, use `gh` when installed and authorized. Never merge, deploy, force-push, or delete data without the required user authorization.

## Playbook routing

Choose the closest playbook and follow its steps in order:

- Investigation: read-only question or design judgment.
- Bug fix: reproduce, find the root cause, fix, and verify.
- Perf issue: measure a reported performance problem and verify the improvement.
- Feature: add behavior with a clear data shape and tests.
- Refactoring: preserve behavior while changing structure.
- Prototype: sketch an empirical or UI question cheaply.
- Authoring or modifying a skill: use `playbooks/authoring-a-skill.md`.
- Babysit or shipping: use the corresponding playbook, but skip Cursor-only automation and cloud-agent steps.
- Multi-phase work: use `playbooks/multi-phase-plan.md` and verify each phase.
- If no playbook fits, load the `figure-it-out` skill to define a short, verifiable workflow.

Playbooks live beside this file in `playbooks/`. The principle skills are available as `principle-*` skills. Load the relevant principle before relying on it.
