# AGENTS.md

## Repository Purpose

This repository contains project-scoped Codex agents and skills.

The goal is to clone this repository on any machine, open it with Codex CLI, and use the included agents immediately.

## Repository Rules

- Do not treat this repository as an application codebase.
- Do not generate production application code unless the user explicitly asks for it.
- Keep all Codex project agents under `.codex/agents/`.
- Keep all Codex repository skills under `.agents/skills/`.
- Keep agent instructions precise, operational and scoped.
- Avoid vague instructions such as "be helpful", "do your best" or "act like an expert" without concrete behavior.
- Do not store secrets, API keys, tokens, credentials or internal URLs in this repository.

## Agent Authoring Rules

Each file under `.codex/agents/` must define:

- `name`
- `description`
- `developer_instructions`

Optional fields may be used only when necessary.

## Usage

Use agents explicitly from Codex when you need a specialized role.

Examples:

- Use the prompt-engineer agent to improve this raw idea.
- Use the software-architect agent to design the architecture.
- Use the security-reviewer agent to review this implementation.
- Use the java-quarkus-engineer agent to implement this use case.