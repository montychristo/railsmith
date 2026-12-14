# What the score missed

Two implementations of a rolling search limit got full credit and still
allowed an extra request. When one old search expired, each let two through.
The third implementation earned 10% credit and got this sequence right.
All three passed the original application suite. This was a separate serial
request check with a local cache.

The [worked examples](../../examples/counterexamples/README.md) turn that
finding and a separate ownership problem into small, original tests.
They use synthetic records and different limits. They do not run the benchmark.

## What we measured

We used the [pinned Agents on Rails tasks](https://github.com/rails/ai-evals/tree/afc757dd10559c2d7a11cb6e2b17dfbd7f5913bb)
locally on macOS with native Codex workers requesting GPT-6.3 Astra at default
effort. The pilot alternated the order of two conditions. Each worker received
one of the 19 Writebook tasks and a fresh app. The guided worker also received
one short Rails API discovery skill. A separate process ran the original suite
and verification checks. The table uses the corrected local paths for both
sets of submissions.

| Pilot, one attempt per task | Full credit | Mean task credit |
| --- | ---: | ---: |
| Without the skill | 13/19 | 73.42% |
| With the first skill | 15/19 | 83.42% |

Three task scores improved, sixteen tied and none declined. This is a small
development comparison on one application. There was no independent enforcement
of the pilot's time and tool targets. Isolation partly relied on instructions.

## Repeating the same tasks

Later workers had more access to application tests and framework source.
Guidance changed between series and stayed fixed across the three rounds
in each series. Each round used fresh submissions on the same familiar tasks.

| Series | Full-credit tasks by round, out of 19 | Mean task credit | Independent rolling limit check |
| --- | --- | ---: | ---: |
| 34 | 19, 18, 19 | 98.42% | 1/3 |
| 37 | 17, 17, 18 | 93.68% | 3/3 |
| 49 | 17, 18, 17 | 92.11% | 3/3 |
| 67 | 19, 19, 17 | 96.84% | 3/3 |

The opening example comes from series 34. All 228 submissions across these
four series passed the required checks. Additional checks changed the credit.
Independent behaviour checks stayed outside scoring. We kept every round.

A separate reservation exercise also cautioned against overclaiming. A
preview cached an old stock value. Another connection changed the available
quantity. The first guided feature solution respected the change and the
unguided solution lost it. On replication, all three fresh attempts in each
condition passed.

## What to take away

Keep a small regression example for the user-visible rule. A high average
can hide a broken sequence. These local results tell us where to look.
They do not establish a general accuracy gain, cost saving or production
incident reduction. The later series had no matching unguided repeat.
The skills published here are edited guidance, distinct from the frozen
experimental versions. Only Writebook is compared above. This is not an
official leaderboard entry.

Reassess after a matched comparison on previously unseen changes with
identical tools, budgets and environments. Count correct solutions without
regressions first. Report losses, ties, failures and time spent.
