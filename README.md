# y.ai.docs

## my docs for AI use :)
### How to use: literally just copypaste the instruction that you need. for example, if an AI isn't writing good emails, use the emails.md prompt file. all files are in /prompts.

### the files

**frontend**

- [frontend-design.md](prompts/frontend/frontend-design.md)
- [design-directions.md](prompts/frontend/design-directions.md)

**writing**

- [humanize-writing.md](prompts/writing/humanize-writing.md)
- [emails.md](prompts/writing/emails.md)
- [technical-writing.md](prompts/writing/technical-writing.md)
- [summaries.md](prompts/writing/summaries.md)
- [social-media.md](prompts/writing/social-media.md)
- [job-applications.md](prompts/writing/job-applications.md)

**code**

- [code-quality.md](prompts/code/code-quality.md)
- [debugging.md](prompts/code/debugging.md)
- [code-reviews.md](prompts/code/code-reviews.md)
- [commits-and-prs.md](prompts/code/commits-and-prs.md)

**general**

- [concise-answers.md](prompts/general/concise-answers.md)
- [explanations.md](prompts/general/explanations.md)
- [brainstorming.md](prompts/general/brainstorming.md)
- [honest-feedback.md](prompts/general/honest-feedback.md)
- [naming.md](prompts/general/naming.md)

### theres also a script

if you live in the terminal, [yai.sh](yai.sh) does the copypasting for you. no clone or install needed:

```sh
# print any prompt (run it in a terminal and it copies to your clipboard instead)
curl -fsSL https://raw.githubusercontent.com/yohaann196/y.ai.docs/main/yai.sh | bash -s -- get emails

# or install it as a real command
curl -fsSL https://raw.githubusercontent.com/yohaann196/y.ai.docs/main/yai.sh -o /usr/local/bin/yai && chmod +x /usr/local/bin/yai
```

then its just `yai list`, `yai get emails`, and `yai apply code-quality` (appends the prompt to your project's CLAUDE.md / AGENTS.md / .cursorrules)
