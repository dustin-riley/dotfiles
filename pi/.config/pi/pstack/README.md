# pstack for Pi Roam

Adapted from [pstack](https://github.com/cursor/plugins/tree/main/pstack), plus `deslop`, `control-ui`, and `control-cli` from [cursor-team-kit](https://github.com/cursor/plugins/tree/main/cursor-team-kit). Both are MIT (see `LICENSE` and `LICENSE-cursor-team-kit`). Taken at commit `6806285baa693aa11896f68bdb1b9d12d54ff779`.

- `../AGENTS.md`: always-on behavior, and the index of playbooks and principles. Replaces `poteto-mode`.
- `../skills/`: skills. Those with `disable-model-invocation: true` aren't in the agent's skills list. Start one with `@<name>`; a playbook can also read it by path.
- `playbooks/`, `principles/`: read by path from the index.
- `subagents.md`: models per role, worktrees, and waking up later.
- `agents/`: the brief for the `no-comments` reviewer.

Pi Roam reads skills from the machine a session works on, so install this on every machine you work on.

## Changed on purpose

- The main agent writes the code. Upstream hands it to a subagent. `interrogate` also runs on risky changes, to replace that separate review.
- PRs open only on request. `babysit` fixes P0 feedback that keeps the agreed architecture and straightforward P1 feedback, and surfaces the rest. It closes out bot threads itself, and never replies to a person without approval. Merging playbooks run only on request.

## Changed to fit Pi Roam

- Models, subagent calls, `/loop`, and cloud agents are replaced by what `subagents.md` describes.
- `recall` cannot search other sessions' full history, and `eval` cannot read a subagent's transcript. Both say so.
- PR watching uses `gh` in place of upstream's watcher script, which needs Bun.

## Left out

`automate-me`, `create-formal-verification-skill`, `maintain-formal-verification-skill`, `statechart`, `ketchup-video`, `make-bot-ui`, `poteto-help`, `setup-pstack`, and the Benny automations.
