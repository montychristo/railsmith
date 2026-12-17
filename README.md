# Railsmith

**The only Rails skill your agent harness needs to know about.**

Give your agent a ticket. Railsmith helps it use the Rails APIs you already
have, follow your app's conventions and test what the user will see.
Your agent picks the [guidance it needs](core/AGENTS.md#skill-routing)
from the first edit through to PR review. For substantial changes, the same
agent takes [one brief second pass](core/AGENTS.md#second-pass-for-substantial-changes)
to spot a simpler approach or a bug the tests might miss.

## Add it to your harness

Open your Rails app in Codex, Claude Code, Cursor, Gemini or another coding
agent. Paste this once per project.

```text
Set up https://github.com/montychristo/railsmith for this Rails app.
Use a local checkout and follow its root AGENTS.md for my harness.
Keep my existing instructions and permissions. Show me the files you'll
change, set it up for this project only and verify that it works.
```

Then ask for a change in plain English.

> Fix the bug where clearing archive history deletes a restored note.
> Add a regression test and tell me what you verified.

Counting deleted history entries misses the bug. The [regression test](examples/counterexamples/README.md#a-restored-note-disappears)
reopens the note and checks its original text. Railsmith asks the agent
to show what proves each requirement and flag anything still unverified.
[Mutation testing and N+1 scans](core/references/acceptance-evidence.md#optional-checks)
are opt-in unless your app already requires them.

## What your team gets

- **On the next PR**, your reviewer can see what changed, which tests passed
  and what could still go wrong in production.
- **Across your software factory**, the agent writing the patch and the one
  reviewing it work from the same [Rails conventions](core/AGENTS.md).
  Your app's rules take priority.
- **Over time**, each regression test gives the next developer or agent a
  concrete rule to preserve. Reusing a built-in Rails method gives you
  one less piece of custom code to maintain.

## How it performed

In a local [Agents on Rails pilot](docs/rsi/rails-counterexamples.md), we
ran each of the 19 Writebook tasks once with and once without guidance.

| GPT-6.3 Astra | Full credit | Mean task score |
| --- | ---: | ---: |
| Without Railsmith | 13/19 | 73.42% |
| With an early Railsmith API discovery skill | 15/19 | 83.42% |

Later runs reached **19/19** on those same tasks. We haven't measured the
current release on unseen apps. [See how two full-credit solutions still
let an extra request through a rate limit](docs/rsi/rails-counterexamples.md#what-the-score-missed).

[Harness setup](AGENTS.md#harness-bootstrap-directive) · [Claude Code setup](docs/claude-code.md) · [Examples](examples/README.md) · [Contribute](CONTRIBUTING.md)
