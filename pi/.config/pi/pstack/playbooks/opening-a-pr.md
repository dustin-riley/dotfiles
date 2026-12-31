### Opening a PR

Open one only when the user asked for it. Never push to a shared branch to get there.

1. Keep unrelated work out. Use a branch or worktree off trunk, and rebase your own commits into small, landable ones.
2. Run the **deslop** skill before you commit and the **no-comments** skill before review.
3. Title: `type(scope): subject`, unless the repository has its own convention.
4. Body: use the repository's PR template when it has one. Fill every required section and keep it minimal. Without a template, use the headings that apply, in this order: `Why`, `What changed`, `Scope`, `Tradeoffs`, `Blast Radius`, `Verification`.
5. Describe the final state, not how it evolved. Include only what a reviewer needs, in under 40 lines. Link logs and long tables.
6. Open it ready for review, not as a draft, unless the user says otherwise.

Opening a PR does not start watching it, answering reviews, or merging it.
