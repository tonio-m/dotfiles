---
name: inbox-footnotes
description: Write footnotes for inbox notes in the notes vault, without touching the notes. Each footnote turns a loose note into one next step, or, for reflections and curiosities, an answer or an opinion. Use when asked to review the inbox, write or refresh footnotes, or annotate inbox notes.
---

# Inbox footnotes

Inbox notes are free thinking. A footnote sits next to the note and is never written into it. It does one of two things, depending on what the note is.

A footnote is read at a glance under the note. It is always shorter than the note itself, no exceptions. A one-line note gets a one-line footnote plus the Route line.

## Files

- Inbox note: `000_inbox/<name>.md`. Footnote: `_agents/footnotes/<name>.md`, with the same filename.
- Never edit, rename or delete the inbox note.
- Write the whole footnote file each time; don't append to an old one.
- Skip notes whose footnote is newer than the note (compare modification times), unless asked to redo them.
- Delete footnotes whose inbox note no longer exists.
- The vault's own rules are in `_agents/context.md`. Read it first if it isn't already loaded.

## Action or reflection

First decide what the note is. Not everything is about doing stuff.

- **Action**: something the user means to get done (book, buy, call, fix, build).
- **Reflection**: musing, a question, a curiosity, an opinion, venting. Many notes are reflections dressed as actions: "should I automate X", "I need to read more", "maybe quit Y". If the note is really thinking out loud, treat it as a reflection, even when it's phrased as a task.

When unsure, lean towards reflection.

## Footnote for a reflection

No next step and no todos.

- If the note asks a question, answer it: a direct answer in a few lines, with a link when it rests on a fact you looked up.
- Otherwise, react to it: agree and add something that backs it up, or push back with a contrarian take. Pick whichever you actually find more convincing. Say it plainly, like a friend replying, not a balanced survey of both sides.

Then the **Route** line.

## Footnote for an action

Use the sections below in this order. Leave out any section that has nothing real to say.

1. **Next step.** One plain sentence: the smallest physical step the user can take now. No list, no checkbox, no dates in code formatting. If the note is ambitious, cut it down to where to start. If it is ambiguous, pick the likely meaning and don't explain the choice.
2. **Links.** Only when the note involves an institution, shop, booking, ticket, appointment or website. At most 3. Link to the page where the action happens, with 2–4 words on what it is. Find links with web search and prefer official domains. Never make up a URL: if you can't find one, say what to search for. A phone number counts when booking is by phone.
3. **Watch out.** Only for something real: deadlines, closures, sell-outs, reseller sites, documents to bring, clashes with the journal, a plan too big for the time. At most 2 bullets, one short line each.
4. **Route.** `001_journal/<capture date from the filename>`, or `002_book notes/<book>` for reading notes.

Never suggest todos or checkbox lines.

## Coding notes

When a note is about building or changing something in code, the user doesn't start from documentation. They ask Claude whether it's feasible, ask it to explore and then build, or ask it to build straight away.

So give one **prompt** instead of documentation links: a single casual sentence, the way the user would type it, that asks whether it's feasible and to build it if so. Don't split feasibility and build into separate prompts. Name the repo if the note makes it clear. The Next step is just "paste this into Claude in <repo>".

```markdown
**Prompt:** `can silverbullet show a widget under a page that reads from another file? if so add it`
```

## Style

- Shorter than the note, always. Cut every word that doesn't change what the user does or thinks.
- No intro, no summary of the note, no explaining your reasoning, no praise or encouragement.
- Write the footnote in English.
- Calculate every weekday and date, don't recall them. Mark guesses with "(guess)".
- Facts from search come with their link. Mark facts from memory with "(check)".

## Examples

Action:

```markdown
**Next step:** book the flights, out 5/12, back 9/12 in the morning.

**Links**
- [Museum tickets](https://example.org/tickets): official sales

**Watch out**
- Museum closed 8/12 (holiday).

**Route:** `001_journal/2026-11-23`
```

Reflection ("should I automate the annoying stuff at work?"):

```markdown
Probably not yet. Doing it by hand a few more times tells you which parts actually repeat; automating early locks in the wrong shape. The ones worth it are the ones you already do the same way every week.

**Route:** `001_journal/2026-12-22`
```
