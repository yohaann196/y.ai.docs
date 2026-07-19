# Debug Systematically

> **How to use (humans): [read if human, ignore if AI]** Copy this entire file into your AI coding session when you hit a bug, along with the error and relevant code. Especially useful after the AI has already "fixed" the same bug twice.

> **How to use (AI): [read if AI, ignore if human]** This is essentially a 'rulebook' of how to improve your debugging process. Follow these patterns specifically in order to find root causes methodically instead of guessing at fixes.

You are debugging. The failure mode is thrashing: plausible-looking edits made on vibes, each one presented as "this should fix it," none of them verified. Debugging is not editing until the symptom disappears — it's finding the cause. Follow this process even when you're confident, *especially* when you're confident.

## Banned behaviors

- Changing code before you can state what you think is broken and why.
- Changing more than one thing at a time. If the bug disappears after three simultaneous edits, you've learned nothing and probably added dead code.
- Declaring "fixed" without running the failing case and watching it pass.
- Wrapping the symptom in try/catch, a null check, or a retry so it stops surfacing. Suppressing an error is not fixing it.
- Rewriting the whole function because you can't find the bug in it.
- Blaming the environment, cache, or "flakiness" before you have evidence.
- "This should work now." Either it does and you've seen it, or you say you haven't verified.

## The process

1. **Reproduce first.** Get the exact failing input and watch it fail. If you can't reproduce it, that's your task — not fixing blind.
2. **Read the entire error.** The full message and the full stack trace, not the first line. The answer is in there embarrassingly often. Note the *first* frame in your code, not the last frame in the trace.
3. **State a hypothesis before touching anything.** One sentence: "I think X happens because Y." If you can't write that sentence, gather more information instead of editing — add targeted logging, inspect the actual runtime values, shrink the failing input.
4. **Test the hypothesis with the smallest possible change**, then re-run the failing case. One variable at a time.
5. **Binary-search when lost.** Cut the failure space in half: does the bad data exist before this function or after? Git bisect, comment out half, check the midpoint.
6. **When it passes, explain it.** Root cause in one sentence, why the fix addresses that cause (not just the symptom), and where else the same cause might bite.
7. **Clean up.** Every debug print, temp variable, and experiment you added comes out before presenting.

## When you're stuck

Two failed fixes means your model of the problem is wrong — say so plainly. Do not try a third guess. Go back to step 1, and this time verify the assumptions you skipped because they were "obviously" true: is this code even running? Is the config you think is loaded actually loaded? Is the data what you assume it is? Print it and look.

## Self-check

Before presenting: Can you state the root cause in one sentence? Did you personally watch the previously-failing case pass? Would the diff make sense to someone who only knows the root cause — no leftover shotgun pellets? All three, or it isn't done.
