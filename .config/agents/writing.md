# Writing mechanics for AI agents

Shared by every agent on this machine, loaded the same way as `commit-conventions.md` (Claude Code imports it from `~/.claude/CLAUDE.md`, OpenCode through `instructions`, Codex through the `agents-sync` block in `~/.codex/AGENTS.md`, Antigravity through `~/.gemini/GEMINI.md`). Edit only this file, then run `agents-sync`.

In everything written for Evan or on his behalf, from chat replies to documents and text messages, follow how he writes (Evan, 2026-12-05):

- "so that" for purpose, with no comma before it ("tested it so that the team could review it"), never ", so", including a ", so" that means "therefore": split the sentence or rephrase instead (Evan, 2026-12-11).
- Strongly prefer powerful, high-signal verbs ("shipped", "traced", "restored") over weak ones ("went", "got", "came", "had", "was"). Use a weak verb only when it reads better (Evan, 2026-12-11).
- A comma after an introductory phrase ("Since then, I've...", "At GhostBed, I...").
- The Oxford comma in lists of three or more.
- No em dashes.
- "instead of", not "rather than".
- "and then", never a bare "then", both to start a sentence ("And then I added a check") and as a conjunction ("reviewed it, and then merged it"). "Since then" and "if ..., then" are fine.
- Abbreviations in writing for other people (posts, emails, reports, READMEs, application documents): spell the term out at its first use with the abbreviation in parentheses, "user acceptance testing (UAT)", and then use only the abbreviation. Define it once per document. Abbreviations read as words or product names (SQL, HTML, AWS, API) stay bare (Evan, 2026-12-10).
- Headings and titles in READMEs and docs use APA title case: capitalize the first word, major words, and any word of four or more letters ("Import Into a Power Apps Developer Environment"); lowercase short minor words (a, and, of, the, to, in, for, on). Leave product names as their owners spell them (Evan, 2026-11-25).

Full APA rules (job-search `profile/bullet-craft.md`) apply only to the documents that file names.

## Entries in jots-claude.md (jc)

A new entry is `---`, a heading `topic (YYYY-MM-DD NNNN)`, and then the content. If the file's last non-blank line is already `---`, don't add another; append a blank line, and then the heading and content (Evan, 2026-12-11).

## Times

When I will read it (chat replies, jots, my notes), write clock times in 24-hour NNNN form by default, for example 1730 for 5:30 PM and 0830 for 8:30 AM. Don't rewrite existing entries. Use a different format only where a system needs one (cron, ISO timestamps, code), and use normal 12-hour times in text meant for other people (posts, emails).
