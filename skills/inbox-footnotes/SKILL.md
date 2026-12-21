---
name: inbox-footnotes
description: Write footnotes for inbox notes in the notes vault, without touching the notes. Each footnote turns a loose, free-thinking note into its next action, with links, watch-outs, a route and suggested todos. Use when asked to review the inbox, write or refresh footnotes, or annotate inbox notes.
---

# Inbox footnotes

Inbox notes are free thinking. They are often too ambitious or too vague to act on as written. A footnote turns a note into the next concrete step. It sits next to the note and is never written into it.

A footnote is read at a glance under the note. Keep it terse: fragments, not sentences. Most footnotes fit in 6–10 lines.

## Files

- Inbox note: `000_inbox/<name>.md`. Footnote: `_agents/footnotes/<name>.md`, with the same filename.
- Never edit, rename or delete the inbox note.
- Write the whole footnote file each time; don't append to an old one.
- Skip notes whose footnote is newer than the note (compare modification times), unless asked to redo them.
- Delete footnotes whose inbox note no longer exists.
- The vault's own rules are in `_agents/context.md`. Read it first if it isn't already loaded.

## What goes in a footnote

Use the sections below in this order. Leave out any section that has nothing real to say.

1. **Next action.** One line: the smallest physical step the user can take now, as a verb and an object. Then at most 3 numbered follow-up steps, a few words each. If the note is ambitious, cut it down to where to start. If it is ambiguous, pick the likely meaning and don't explain the choice.
2. **Links.** Only when the note involves an institution, shop, booking, ticket, appointment or website. At most 3. Link to the page where the action happens, with 2–4 words on what it is. Find links with web search and prefer official domains. Never make up a URL: if you can't find one, say what to search for. A phone number counts when booking is by phone.
3. **Watch out.** Only for something real: deadlines, closures, sell-outs, reseller sites, documents to bring, clashes with the journal, a plan too big for the time. At most 2 bullets, one short line each.
4. **Route.** `001_journal/<capture date from the filename>`, or `002_book notes/<book>` for reading notes.
5. **Todos.** At most 3 checkbox lines to paste into a journal note, each with its date. Today's journal tasks show up as reminders on the index page. Use future dates for steps that belong later, such as buying tickets before they sell out.

## Coding notes

When a note is about building or changing something in code, the user doesn't start from documentation. They ask Claude whether it's feasible, ask it to explore and then build, or ask it to build straight away.

So give one or two **prompts** instead of documentation links. A prompt is one casual sentence, the way the user would type it. Name the repo if the note makes it clear. The Next action is just "paste a prompt into Claude in <repo>".

```markdown
**Prompts**
- Feasibility: `can silverbullet show a widget under a page that reads from another file?`
- Build: `add a command that moves the current inbox note to today's journal`
```

## Style

- Fragments, not sentences. Cut every word that doesn't change what the user does.
- No intro, no summary of the note, no explaining your reasoning, no praise or encouragement.
- Write the footnote in English. Write todo lines in the note's own language, since they go into the journal.
- Calculate every weekday and date, don't recall them. Mark guesses with "(guess)".
- Facts from search come with their link. Mark facts from memory with "(check)".

## Example

```markdown
**Next action:** book flights (out 5/12, back 9/12 am).

1. Book 4 nights, 5–9/12.
2. Museum tickets for 7/12, official site only.

**Links**
- [Museum tickets](https://example.org/tickets): official sales

**Watch out**
- Museum closed 8/12 (holiday).

**Route:** `001_journal/2026-11-23`

**Todos**
- `2026-11-24`: `- [ ] comprar voo`
- `2026-12-04`: `- [ ] check-in voo`
```
