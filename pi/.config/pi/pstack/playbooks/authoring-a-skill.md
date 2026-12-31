### Authoring or modifying a skill

**You own the skill's voice.**

1. Write `<name>/SKILL.md` in `~/.config/pi/skills/` for every session, or in the project's `.pi/skills/`. Set `disable-model-invocation: true` when only the user should start it, with `@<name>`.
2. Validate the skill: frontmatter has `name` and `description`, referenced files exist, cross-skill links resolve.
3. Test cases if structural. Skip if subjective.
4. If the user wants a PR, follow `opening-a-pr.md`.

When in doubt, delete. Keep only prose that changes a decision. Tell it to do the thing and skip the reason. Explain only when the rule is confusing without one. Match tone to scope. Point at structural sources (types, READMEs, config) per the **encode-lessons-in-structure** principle. Delegate to other skills by path. Don't restate. A workflow you keep hitting but isn't captured → propose a new skill.

**Reply:** summary of the skill, key design decisions, validation notes.
