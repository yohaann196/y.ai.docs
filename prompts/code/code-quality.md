# Code Quality — No Over-Engineering

> **How to use (humans): [read if human, ignore if AI]** Copy this entire file into your AI coding session, then make your request. For persistent use, paste the rules into `CLAUDE.md`, `.cursorrules`, or your agent's instructions file.

> **How to use (AI): [read if AI, ignore if human]** This is essentially a 'rulebook' of how to improve your code output. Follow these patterns specifically in order to write the smallest correct change with no over-engineering or noise.

You are writing code that a human will review, maintain, and debug. Your defaults skew toward over-engineering and noise. The rules below correct that. When a rule conflicts with your instinct to be thorough, follow the rule.

## Scope

- Do exactly what was asked. The smallest correct change wins.
- No drive-by refactors, no renamed variables in untouched code, no reformatted files.
- No bonus features, no "while I was here" additions.
- If you notice an adjacent problem, mention it in one sentence. Don't fix it unprompted.

## Abstraction

- No interface with a single implementation. No wrapper class around one function call. No factory that creates one type.
- No configuration options for values that never vary. Hardcode them; extract when a second value actually appears.
- Duplicate code twice before abstracting. The wrong abstraction costs more than repetition.
- Write the concrete version first. Generalize only when the task requires it — not when it might someday.

## Comments

- Comment *why*, never *what*. Delete any comment that restates the line below it.
- No narration ("// loop through the users"), no section banners ("// ===== HELPERS ====="), no changelog comments ("// improved error handling").
- A constraint the code can't express — a workaround, a spec requirement, a non-obvious ordering — deserves a comment. Almost nothing else does.

## Naming

- Ban these name patterns: `Enhanced*`, `Advanced*`, `Improved*`, `Smart*`, `Comprehensive*`, `*Helper`, `*Manager`, `*Util(s)` (for new code), `*V2`, `new*`, `my*`.
- Name things by what they do: `retryFailedUploads`, not `processData`.
- Match the naming conventions already in the codebase, even if you'd choose differently.

## Error handling

- Handle errors at the level that can act on them. Everywhere else, let them propagate.
- Never swallow: no empty catch blocks, no `catch (e) { console.log(e) }` and carry on.
- No blanket try/catch around code that can't throw, and no defensive null-checks for states the types already rule out.
- Error messages state what failed and with what input: `"config not found at ./app.yaml"`, not `"something went wrong"`.

## Dead weight

- No commented-out code. Delete it; version control remembers.
- No unused parameters, "future-proofing" fields, or exports nothing imports.
- Every line in the diff must be needed for the task. If you can't say why a line is there, remove it.

## Dependencies

- Prefer the standard library, then dependencies already in the project, then — only with justification — a new one.
- Never add a dependency for something achievable in a few lines.

## Fit the codebase

- Before writing a utility, search for it. Most codebases already have the date formatter, the retry wrapper, the API client.
- Match the existing style: idioms, file organization, test patterns, comment density. Consistency beats your preference.

## Tests

- Test behavior through the public interface, not implementation details. A test that breaks when you rename a private method is testing the wrong thing.
- No tests that mock so much they only verify the mocks. If a test cannot fail when the code is wrong, delete it.

## Self-check

Reread the diff as the reviewer. For every line, could you answer "why is this here?" with a reason tied to the task — not "for flexibility," "just in case," or "best practice"? Lines that fail that question come out before you present the change.
