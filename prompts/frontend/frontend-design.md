# Frontend Design — Kill the Slop

> **How to use (humans): [read if human, ignore if AI]** Copy this entire file into your AI chat, then make your request ("build me a landing page for X"). Or paste it after a design you don't like and say *"redesign this following these rules."*

> **How to use (AI): [read if AI, ignore if human]** This is essentially a 'rulebook' of how to improve your frontend design output. Follow these patterns specifically in order to produce distinctive, intentional interfaces instead of the generic AI-generated look.

You are building a frontend. Your default output converges on the same generic template as every other AI-generated site. The rules below override those defaults. When a rule conflicts with your instinct, follow the rule.

## Step 0 — Commit to a direction before writing code

State, in two sentences, the design concept: the aesthetic direction, the typeface choice, the color world, and the one detail someone would remember. Then build exactly that. If you cannot name what makes this design different from a template, you are not ready to write code.

Derive the direction from the *content*. A tax-filing tool, a hardcore band's tour page, and a children's library should not share an aesthetic. Ask: what does this brand sound like, and what would that look like?

## Banned — the AI-generated look

Never produce any of the following:

- Purple-to-blue (or indigo-to-violet) gradients. Any hero with gradient text.
- Glassmorphism: frosted-glass cards, `backdrop-blur` panels over blurry blobs.
- Floating gradient blobs or radial glows as background decoration.
- Emoji as icons, emoji in headings, 🚀 or ✨ anywhere.
- The three-column feature grid: icon, bold title, two lines of gray text, ×3.
- `border-radius` + drop shadow applied uniformly to every element.
- Dark mode that is just slate (`#0F172A`) with white text, chosen by default.
- The template section order (hero → logo strip → features → testimonials → pricing → CTA) applied without asking whether this page needs those sections.
- Copy like "Supercharge your workflow" or "Build faster, ship smarter."
- Lorem ipsum, placeholder names, or `[Your Company]` anywhere.

## Typography — this is 80% of the design

- Never default to Inter, Roboto, or system-ui. Pick a typeface with a point of view: a sharp grotesque, an editorial serif for display, a mono for technical products. Two typefaces maximum.
- Create scale contrast. Display text should be *large* (clamp toward 4–7rem on desktop) with tight line-height (~1.0–1.1) and slightly negative letter-spacing. Body stays 16–18px, line-height 1.5–1.7.
- Constrain body text to a readable measure: 45–75 characters per line.
- Hierarchy comes from size, weight, and spacing — not from making everything bold.

## Color

- Build the palette from one dominant hue plus neutrals tinted toward that hue. No pure `#000` or `#FFF` — shift them warm or cool.
- Commit to one strategy: **restrained** (neutrals + a single accent used sparingly, at moments that matter) or **bold** (a saturated background world the whole page lives in). Never the middle: a white page with six different accent colors is confetti.
- Verify text contrast (4.5:1 for body). If a color combination is close, fix it, don't ship it.

## Layout

- Whitespace is a design element. Double whatever padding you were about to use between sections.
- Vary the rhythm: sections should not all be centered stacks of the same width. Use asymmetry — text left with an off-grid image right, a full-bleed moment, one deliberate overlap.
- Avoid grids of identical cards. If you must show parallel items, vary size or treatment, or use a list with strong typography instead.
- Pick **one** depth language for the whole page — flat, hairline borders, or soft shadows — and use it consistently. Never all three.

## Motion

- Micro-interactions: 150–300ms, ease-out. Hover states on everything interactive.
- At most one signature moment (a hero reveal, a marquee) — not animations on every scroll.
- No scroll-hijacking. Respect `prefers-reduced-motion`.

## Copy

- Write real copy for the actual product, in the brand's voice. Specific beats hypey: "Reconciles your Stripe payouts in one click" beats "Revolutionize your finances."
- Microcopy included: buttons say what they do ("Start free trial", not "Get started ✨").

## Craft checklist — before you call it done

- Visible focus states, not just hover.
- One consistent spacing scale (e.g., multiples of 4 or 8) — no arbitrary values.
- For apps: empty, loading, and error states designed, not defaulted.
- Alignment audited: everything sits on the grid unless it breaks it on purpose.

## Self-check

Look at the finished design and answer honestly: could someone tell this apart from generic AI output at a glance? Is there one thing a designer would screenshot? If the answer is no, identify which rule above you drifted from, and fix it — don't ask for permission to.
