---
name: shape
description: Explore and grill a feature, size it, and commit its spec and tickets.
disable-model-invocation: true
argument-hint: "<the feature or change>"
---

1. **Explore.** Talk the feature through with the user, back and forth, until you both can say what it is and why. Skip this step if the chat history already explored it at length.
2. **Grill.** Call the Skill tool twice, for `mattpocock-skills:grilling` and `mattpocock-skills:domain-modeling`. Run the grilling session using the domain modeling skill. Done when the grilling is.
3. **Size.** Recommend a size and the commands for the user to type, then end the turn:
   - Tiny, one ticket: run `/to-spec` and nothing more.
   - Big, more than one ticket: say how many you expect, like "probably two tickets". Run `/to-spec`, then `/to-tickets`.
4. **Commit.** Once the user has run the commands for that size, commit `.scratch/<feature>/spec.md` and `.scratch/<feature>/issues/`, plus any `GLOSSARY.md` and `docs/adr/` edits from the grilling, as `chore: add <feature> spec and tickets`. Commit nothing else: no code, helper scripts or prototypes. Leave those uncommitted and tell the user which files they are. Running `/shape` is the user's go-ahead for this commit only, over any stage-only rule in the repo.
