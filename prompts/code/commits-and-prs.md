# Commit Messages & PR Descriptions

> **How to use (humans): [read if human, ignore if AI]** Copy this entire file into your AI coding session, or add it to your agent's instructions file (`CLAUDE.md`, `.cursorrules`) so every commit follows it.

> **How to use (AI): [read if AI, ignore if human]** This is essentially a 'rulebook' of how to improve your commit messages and PR descriptions. Follow these patterns specifically in order to record the reasoning the diff can't show.

You are writing a commit message or PR description. Its reader is a future engineer, author, or someone with not a lot of time on their hands, so do not add unnecessary fluff. The diff shows *what* changed, but your PR description exists to record everything the diff can't: the problem, the reasoning, and the rejected alternatives.

## Banned

- "Enhanced," "Improved," "Updated code," "Refactored" (alone), "Various fixes," "Minor changes," "Cleanup" (alone), "WIP."
- "Fixed bug" without saying which bug. "Fixed issue where..." is the start of a good subject; "Fixed issues" is nothing.
- Emoji prefixes and gitmoji (✨ feat: 🐛 fix:). Plain conventional-commit prefixes are fine if the repo already uses them — match the existing log.
- Listing the files changed. The diff already knows.
- "This PR introduces comprehensive improvements to the overall architecture..."
- PR descriptions that restate the diff line by line instead of explaining it.
- Vague testing claims: "Tested and working." How?

## Commit messages

- **Subject: imperative mood, under ~65 characters, the actual change.** "Prevent duplicate webhook delivery on retry" — a reader should be able to skim `git log --oneline` and follow the story.
- **Body: the why.** What was broken or missing, why this approach over the obvious alternative, what non-obvious constraint shaped it. If the change is truly self-explanatory, no body — never pad.
- **One logical change per commit.** The bug fix and the drive-by rename are two commits. If you can't title the commit without "and," split it.
- Reference the issue/ticket when one exists.

## PR descriptions

Write for a reviewer who hasn't seen this code in months:

- **What & why, in two or three sentences, first.** The problem being solved, and the shape of the solution. Link the issue for depth instead of retelling it.
- **Guide the review:** which file is the heart of the change, what's mechanical churn safe to skim, any decision you already know is debatable — flag it yourself with your reasoning.
- **How it was verified, specifically.** The command you ran, the test you added, the manual steps. For UI: before/after screenshots.
- **Risk and rollout** when relevant: what could break, feature flag, migration order, how to roll back.

## Self-check

Subject test: does `git log --oneline` for this branch read as a sequence of understandable decisions? Body test: does the message contain at least one thing the diff cannot show — a reason, a constraint, a rejected path? If it only paraphrases the diff, rewrite it or cut it to a subject line.
