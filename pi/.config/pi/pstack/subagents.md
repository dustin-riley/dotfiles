# Subagents in Pi Roam

The main agent writes the code. Subagents review, research, compete on designs, or take a cleanly separate part. This file replaces pstack's model rule and agent wrapper.

## Models

Look up provider ids with `pi__providers__model_provider__models`. If a model is missing, use the newest of the same family, or drop the seat and say so.

| Role | Model |
| --- | --- |
| `interrogate` reviewers | `claude-opus-5-6` high and `gpt-6.3-astra` high |
| `arena` runners | the same two; add `claude-fable-5-2` high when the user asks |
| `arena` judge, cross-model review | whichever of the two is not from your own vendor |
| `swarm` workers, verifiers, `no-comments`, everything else | yours: leave `model` out |

## Starting one

- Use `pi__subagents__tools__spawn` in Code Mode. Start a batch in one script without `wait`, then end your turn. Each report arrives as a message. Never poll.
- Its folder and machine are yours unless you pass `location`. It gets the global AGENTS.md and the skills of the machine it works on, and nothing from this conversation.
- Write a brief that stands alone: the goal, the scope, full paths, what is already decided, how to verify, and what to report.
- A subagent cannot start subagents. When a step it owns needs one (`interrogate`, `swarm`, `arena`, `no-comments`), you run that step.
- To keep one from editing, say so in the brief and check `git status` afterwards.
- Use a fresh subagent for a retry or a new item. Give it the original brief, later directions, and the last report. Message an existing one only when it holds state that is costly to move.
- You own the result. Read the diff, rerun the evidence, and write your own summary.

## Keeping them apart

Agents that write files, or run the app, each get their own git worktree on the machine this session works on:

```bash
git worktree add --detach <parent folder>/<repo>-<name> <commit>
```

Pass that folder as `location`. Copy uncommitted changes in when they are part of the work. Give each its own ports and data folder. Remove the worktrees you made once their work is combined or dropped.

If ports, databases, or load would still clash, use a separate machine the user already has running. Ask before you create one, because it can cost money.

## Waking up later

Pi Roam has no scheduler. Start a subagent without `wait` whose only job is one blocking command, then end your turn. Its report wakes you.

- For an event: `gh pr checks <pr> --watch`, or a loop that ends when the condition holds.
- For a time: `sleep 3600`.
- Start the next one each time you wake, until the exit condition holds.

This works only while the computer that runs Pi stays awake. Say so before an overnight run.
