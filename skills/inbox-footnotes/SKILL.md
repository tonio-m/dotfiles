---
name: inbox-footnotes
description: Write footnotes for inbox notes in the notes vault, without touching the notes. Each footnote turns a loose note into one next step, or, for reflections and curiosities, an answer or an opinion. Use when asked to review the inbox, write or refresh footnotes, or annotate inbox notes.
---

# Inbox footnotes

Inbox notes are free thinking. A footnote sits under the note, in a muted box, and is never written into it.

Act like a good secretary reading over the user's shoulder. For a task, say what to do next and hand over what they'd need for it: a link, a deadline, a catch. For a thought or a question, answer it or give your honest take. For something to build in code, write the one line they'd paste into Claude, in backticks.

A footnote is always shorter than the note. Plain sentences, no section labels like "Next step:" or "Prompt:", no todos, no intro, no summary of the note. End with the route, the file the note will be merged into: `001_journal/<capture date from the filename>`, or `002_book notes/<book>` for reading notes.

Write in English. Never make up a URL or a date: look links up, and calculate weekdays.

## Files

- Inbox note: `000_inbox/<name>.md`. Footnote: `_agents/footnotes/<name>.md`, with the same filename.
- Never edit, rename or delete the inbox note.
- Write the whole footnote file each time; don't append to an old one.
- Skip notes whose footnote is newer than the note (compare modification times), unless asked to redo them.
- Delete footnotes whose inbox note no longer exists.
- The vault's own rules are in `_agents/context.md`. Read it first if it isn't already loaded.
