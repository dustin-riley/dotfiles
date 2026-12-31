### Feature

**You own the design and the result.**

1. Trace the affected subsystem.
2. Run the **architect** skill for the shape when the change crosses a function boundary.
3. Order the work. Name what must land first, what is independent, and what state is shared. Split shared state before you serialize it (the **separate-before-serializing-shared-state** principle).
4. Name the data shape and its organizing structure before writing logic (the **model-the-domain** principle). Then build in small units, checking each before the next (the **sequence-verifiable-units** principle). When parts are cleanly separate and large enough to pay for the handoff, give each to a worker with the **swarm** skill, then combine and test the result yourself. Port improvements to a shared primitive to every consumer.
5. Verify on the real surface (the browser, app, or CLI, driven by you). "Inconclusive" or wrong-surface is not a pass. Flag it.
6. Run the **interrogate** skill when the design is contested or the change is risky.
7. If the user wants a PR, follow `opening-a-pr.md`.

**Reply:** what you built, what you chose and why, how you verified it, and open decisions. Use a table for design alternatives.
