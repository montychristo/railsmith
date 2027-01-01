# Experiments

## RSI-001 — 2026-11-11 — retained foundation

**Problem:** the seed provided useful Rails placement rules but no executable
examples, workflow evaluation loop, separate verdict/risk contract or publication
gate for the exact staged snapshot. Adoption could replace existing instructions.
This was observed by inspecting the seed revision `6dcef03`.

**Hypothesis:** an original runnable module, safer local adoption, explicit review
contract and fail-closed staged checks provide a useful foundation for repeatable
contributions without accumulating untested prose.

**Baseline:** source inspection, not a live model comparison. No claim is made
about changes in coding speed or model defect detection.

**Success criteria:** meaningful example tests pass; adoption preserves existing
instructions and is repeatable; the scanner rejects staged sensitive material
even when the working copy has been cleaned; malformed scanner configuration
fails; an independent review identifies remaining limits.

**Candidate results:** Python's unittest runner passed 34 cases (18 repository
gate cases and 16 adoption cases). The Ruby example passed 12 tests with 400
assertions on Ruby 3.4.2 / Minitest 6.1.0. Shell syntax, repository doctor and
skill metadata validation passed. Adoption tests use disposable Git repositories;
shared instructions remain unchanged and local paths are excluded from Git.

An independent six-scenario rubric walkthrough correctly separated quality from
deployment risk, withheld a verdict with missing required evidence, rejected
contradictory blocker scores, allowed a no-change day and avoided a trivial
service wrapper. This is a manual development exercise, not a matched live-model
experiment or evidence of improved model accuracy.

**Independent review:** found and corrected a scanner path issue (symlinked
parent directories), conflicting backup guidance, and the risk of putting local
installation paths in tracked instructions. The installer now uses an ignored
local bridge. Use the commit and CI run as the exact published snapshot.

**Decision:** keep the deterministic safeguards and example; retain the guidance
as a testable foundation. Live Claude adoption and measured agent effectiveness
remain unverified. **Reassess:** first weekly review, then
whenever a real adoption, review or publication failure contradicts the guidance.

## RSI-002 — 2026-11-12 — validate structured review decisions

The baseline at `69b4c16` specified verdict and risk in prose. A local JSON
validator now derives verdict and human-review requirements and rejects
assessments with missing required verification, contradictory blockers,
mismatched snapshot IDs or action fields.

The synthetic migration assessment returned GREEN with HIGH deployment risk
and required human review. Changing only the current working-tree ID rejected
the same assessment. Fifteen CLI tests cover these cases, incomplete assessments
and malformed input. The validator checks the evidence structure and compares
caller-supplied IDs. It cannot establish that the evidence is accurate or that
the IDs were freshly captured.

Retain as an optional review check. Reassess when a real caller integrates it
or a review exposes a contradiction the validator misses.

## RSI-003 — 2026-11-13 — demonstrate database uniqueness under contention

The [database example](../../examples/database-contention/README.md) tests
one reading-list entry per book. A forced interleaving of two check-then-insert
callers without an index produced two rows. With a composite unique index and
a targeted conflict handler, PostgreSQL reported the second writer blocked
before commit. The writers then reported one addition and one duplicate, with
one committed row. Distinct pairs succeeded, a direct duplicate failed, and
the database rejected a null key.

Retain the fixture in CI. All three cases passed on PostgreSQL 16 with Active
Record 8.1, including ten seeded reruns. This covers one committed race at
read-committed isolation. Reassess when the supported database version changes
or the test fails to observe contention.

## RSI-004 — 2026-11-14 — hold an uncertain submission on job redelivery

The [print job example](../../examples/job-redelivery/README.md) exercises
serialized Active Job deliveries with PostgreSQL and a fake printer. The
mark-success-after-reply baseline printed twice when the first reply was lost.
A committed conditional update limited the candidate to one submission per
request after a lost reply or a failed receipt write. A second connection saw
the claim during submission. A new request for the same document succeeded,
and execution inside a transaction was rejected before printing.

Retain the six cases in CI. Unconfirmed requests require reconciliation and
may represent zero or one print. Reassess if an example adds a provider with
documented idempotency or a reliable lookup API.

## RSI-005 — 2026-11-15 — check production build artifacts

The PR workflow gave no production build procedure at `6529609`. In a
disposable Rails 8.1.4.1 and Propshaft 1.3.2 app, the version command and
production precompile both succeeded with a missing stylesheet. Bundler 2.6.2
also rewrote a stale lockfile during an ordinary local install.

The [build reference](../../core/references/rails-runtime-checks.md) reproduced
the fingerprinted stylesheet on Ruby 3.4.2. Its manifest check rejected the
missing asset despite successful precompilation. Frozen install rejected an
out-of-sync Gemfile before precompilation and left the lockfile unchanged.
A local setting that disabled frozen mode was rejected before install.

Retain as an on-demand check for build changes. The exercise used one pipeline
and a disposable app. Reassess when another pipeline needs a worked example.

## RSI-006 — 2026-11-16 — verify each shell entrypoint

The weekly review of RSI-001 through RSI-005 found a recurring evidence gap:
an individual check can pass while the behaviour it appears to cover fails.
The contention, redelivery and build examples each exposed such a gap.
Their synthetic results and the review validator's results establish tool and
fixture behaviour. Agent false alarms, missed findings and host adoption
still need matched evaluations or host-specific checks.

At `01f4012`, the shell command shared by CI and two guides accepted faults
in its second and third arguments. On Bash 3.2, only a fault in the first
script returned a nonzero status. Doctor already parsed scripts with
recognized shell shebangs, so the standalone step was redundant. In disposable
Git fixtures, the old doctor accepted missing entrypoints or malformed
entrypoints without shebangs. The candidate rejects both for each of the three
paths, in the working tree and in the index. A repaired working copy still
leaves a staged failure visible.

Keep one gate in doctor and one contributor checklist. Linking to that
checklist removed 369 bytes from the root agent instructions. Reassess when
an entrypoint changes or the workflow misses a syntax fault.

## RSI-007 — 2026-11-17 — exercise review findings on real queries

At `cfeecb5`, the review controls described expected decisions without a patch
or an executable example of the reported behavior. The
[workspace notice cases](../../evals/review-scoping/README.md) give reviewers the
same request and caller context with one patch at a time. The assessor can
record a missed finding and an unsupported scoping finding separately.

On Active Record 8.1.4.1 and SQLite 3.53.2, the unchanged query returned only
the caller's published notice for either workspace. Patch A also returned the other workspace's
preview, while patch B returned only the local published and preview notices.
Substituting A for B in a scratch copy made the oracle fail on the clean
control. A clean patch pinned to one workspace also failed when called from
the other workspace. This run exercised query behavior. Live reviewer detection and
false-alarm rates remain unmeasured.

Keep the cases for development. Reassess with matched attempts and unseen
cases before drawing conclusions about guidance effectiveness.

## RSI-008 — 2026-11-18 — test a Turbo Drive form in the browser

At `1533f30`, Railsmith had no browser example for Turbo form validation.
The [note form](../../examples/turbo-form/README.md) now tests response status,
draft retention, navigation and the saved row on Rails 8.1.4.1, Turbo Rails
2.0.23 and headless Chrome 157. The request and system tests passed.

In disposable copies, a 200 failure response prevented the validation error
from rendering. Removing Turbo left the request test green but failed the
browser assertion that the original document survived submission.

Keep the example in CI. It covers one Chrome journey with SQLite. Reassess
when a frame or stream needs a different test design.

## RSI-009 — 2026-11-19 — stabilize the Turbo test browser pair

At `662214b`, matching headless Chrome and ChromeDriver 158.0.8127.36
completed the form assertions on macOS, then failed in Capybara 3.40.0's
session reset because Chrome rejected the wildcard storage origin.

With an empty cache and a 158 driver on PATH, Selenium Manager selected
Chrome for Testing and ChromeDriver 157.0.8103.78. The two Rails tests passed
with 13 assertions and clean teardown. Removing Turbo still failed the browser
document-identity assertion while the request check passed.

The initial cross-platform pin failed to start downloaded Chrome on Ubuntu CI.
Limit the pin to macOS and let Ubuntu CI use its installed pair. Reassess when
a newer matching pair completes the same assertions and teardown.

## RSI-010 — 2026-11-20 — verify review fixtures in CI

At `6a53baa`, Checks did not run the workspace notice verifier. Replacing
the clean patch with the seeded patch in a disposable copy passed doctor
and the Python and narrow-interface suites. The verifier rejected the extra
foreign preview in the clean case.

Run the verifier in Checks. The unchanged base, seeded fault and clean
control passed all six query checks locally. This verifies the case evidence.
Reviewer detection and false alarms still need matched attempts on unseen cases.

## RSI-011 — 2026-11-21 — exercise callers after a namespace move

At `8a0e73a`, the architecture reference advised an autoload check for
constant moves. A disposable Rails 8.1.4.1 app using Zeitwerk 2.8.3 passed eager
loading, the focused presenter test and the request test before and after
moving `NoteHeading` to `Notes::NoteHeading`.

Moving only the file failed eager loading. Moving the file and constant but
leaving the old view call passed eager loading and the focused test. The
request then failed with an uninitialized constant in the view.

Keep both checks in the [worked move](../../core/references/rails-architecture.md#move-an-existing-class-into-a-namespace).
The exercise covered one presenter and its view caller. Reassess when a move
involves class names persisted outside the source tree.

## RSI-012 — 2026-11-22 — run a matched review smoke trial

At `36cce18`, the workspace notice evaluation had fixture results only.
We ran four fresh Codex subagent attempts on a new synthetic Active Record case.
Each reviewer inspected one patch and its batch caller without tools, under
the same 200-word response limit. The candidate arm added only the
[check-selection guidance](../../core/references/rails-code-review.md#select-checks-by-the-changed-behaviour)
at that revision.

On Active Record 8.1.4.1 and sqlite3 2.9.5, standalone rejection left no row in
either patch. In a batch, the seed committed a rejected row with its accepted
siblings. The control's savepoint discarded the rejected row and preserved
its siblings. See [Active Record nested transactions](https://api.rubyonrails.org/v8.1.0/classes/ActiveRecord/Transactions/ClassMethods.html).

| Guidance | Seeded batch rollback defect | Control batch rollback |
| --- | --- | --- |
| Generic review prompt | Detected | No false alarm |
| Same prompt plus Railsmith check selection | Detected | No false alarm |

Both arms completed both attempts with zero misses and zero false alarms on the
scored rollback behavior. Three reports also questioned non-string codes. The
patches call `upcase`, and the supplied input contract left their reachability
unresolved. Keep the [matched trial procedure](../../evals/README.md#run-a-matched-review-trial).
One patch pair and one attempt per arm per patch support a smoke test only.
In the next unseen case, specify caller input types and include a defect
that requires tracing more than one caller.

## RSI-013 — 2026-11-23 — verify both rollback callers

The seven-run review of RSI-006 through RSI-012 found repeated gaps between
checks and the behavior they were meant to cover. Request tests missed a
Turbo regression, eager loading missed a stale view caller, and a local
browser pin failed on the first Ubuntu push. Ubuntu passed after keeping its
installed browser pair. The one matched smoke trial tied on the scored defect
with no rollback false alarms. Three of four reports raised a type question
the packet could not resolve. Additional host adoption and a review accuracy
gain remain unmeasured.

At `4507ab9`, the recorded rollback case had no public verifier. The new
[label rollback case](../../evals/review-rollback/README.md) supplies typed
caller contracts and exercises both entry points. Active Record 8.1.4.1 with
the sqlite3 2.9.5 gem returned the expected rows for all three variants.
Only the seed persisted the reserved row during a batch. Using the seed as
the control failed the batch check after the standalone checks passed.

Keep the verifier and use the caller preflight on fresh trials. The unchanged
root and core instructions total 7,148 bytes. The workspace case now links
to the shared procedure, shrinking that case guide by 158 bytes. The two
guides combined grew by 20 bytes with the new preflight and case link.
Reassess after another matched trial or when either caller's contract changes.

## Counterexamples for Rails changes — 2026-12-14

The [local Writebook study](rails-counterexamples.md) found a rolling quota
failure in two full-credit submissions. We added three optional skills and
[two runnable cases](../../examples/counterexamples/README.md). The baseline
at `7995d69` had neither case. The prediction was that changing the timing
or checking a surviving record would expose mistakes that a simple burst
or deletion count missed.

On Ruby 3.4.2 with Active Record 8.1.4.1 and SQLite, both examples passed
six tests in total. Substituting a fixed window broke the staggered case.
Adding a reverse deletion cascade made the restored note unreadable.
Keep the examples and reassess the guidance against unseen work. The
published skills have no measured effect on agent accuracy yet.

## One second pass — 2026-12-14

At `acdd074` the core required verification but gave no stopping rule for
reconsidering a working approach. The [new rule](../../core/AGENTS.md#second-pass-for-substantial-changes)
asks the same agent to challenge one decision on substantial changes.

In a manual walkthrough for a rolling quota, we asked whether a simpler fixed reset
would work. The [Ruby example](../../examples/counterexamples/window_test.rb)
passed all three tests. Substituting a fixed reset in the staggered assertion
failed only that check. Keep the rolling policy. A copy edit skips the pass.

Keep the rule provisionally. It adds 562 bytes to the core. Reassess if it
causes speculative rewrites or repeated checks. Agent impact and credit
savings are unmeasured.

## Job redelivery under claim contention — 2026-12-17

At `3258ab5`, the six job tests still passed after replacing the conditional
claim with a status read followed by an unconditional write. The existing
overlap test starts the duplicate after the first claim has committed.

On PostgreSQL 16 with Active Record 8.1.4.1, holding the row lock queued both
deliveries before either could claim it. The conditional update produced one
submission and one stored receipt. The read-then-write variant produced two
submissions. The stock contention test passed ten seeded reruns.

Keep the test in the [job redelivery example](../../examples/job-redelivery/README.md).
It uses serialized Active Job deliveries and a fake printer. Reassess if
the example changes its claim strategy or adds a queue backend.

## Evidence for each requirement — 2026-12-17

At `f81679c`, completion called for check results but left the reader to
match them to the ticket. Try [one result per requirement](../../core/references/acceptance-evidence.md),
reusing the same run. The core grew by 296 bytes. Routine edits need no
new plan. Broader scans remain optional unless required by the project.

In a manual walkthrough, one run of `ruby examples/counterexamples/query_test.rb`
covered label accuracy and query count. On Ruby 3.4.2, Active Record 8.1.4.1
and SQLite, one and five books each took two queries. Removing the preload
left labels correct but produced six queries for five books. Returning the
first shelf name for every book kept the preload but broke the label check.
A page latency claim would still lack evidence.

Keep this guidance provisionally. Revisit if it repeats checks or obscures
gaps in a real review. We did not measure agent behaviour or cost.

## Discover review fixture verifiers — 2026-12-18

In a scratch copy of `fb31400`, the Checks step passed with a third review
directory whose verifier would exit 17. It ran only the two named verifiers.

The discovery loop ran both published cases and the new passing verifier in
a scratch copy. It returned 17 with the failing verifier and failed when a
case lacked its verifier or no case directories existed. A similarly named
file outside a case directory had no effect.

Keep the [case convention](../../evals/README.md#review-a-patch). Revisit
discovery if a runnable case needs a different layout or runtime.

## Verify an overlapping insert after rollback — 2026-12-19

At `d5cbcc9`, the three database tests passed. The indexed overlap covered
only a committed first insert. The [new rollback case](../../examples/database-contention/README.md)
observed the second session waiting on the first in PostgreSQL 16.4.
After rollback, the waiting call returned `:added` and the only row for the
pair had a different ID from the rolled-back row. Deliberately committing instead
made the new test fail on `:already_present`. All four stock tests passed
ten seeded runs.

Keep both outcomes. This covers two sessions at read-committed isolation.
Reassess if the example changes its write operation or isolation level.

## Isolate workspace review variants — 2026-12-20

At `d0245c5`, the [workspace verifier](../../evals/review-scoping/verify.rb)
reopened the same model for each patch. In a scratch case, patch B called a
helper defined only by patch A, and all six checks passed.

With a separate model namespace for each variant, the original fixtures still
pass. On Active Record 8.1.4.1 and sqlite3 2.9.5, the scratch case now stops in
patch B at the missing helper. Restoring the helper in B passes all six checks.

Keep the separate namespaces. This verifies model queries in one Ruby process.
Reassess isolation if a fixture starts changing shared classes or process state.

## Verify the provisional label insert — 2026-12-21

The weekly review found several checks passing while missing required behavior.
A job test missed contention before the claim, CI skipped an unlisted verifier,
and a review control inherited a helper from the seed. The new public evidence
covers fixture behavior. Review accuracy, tool adoption and the utility of
the second-pass rule remain unmeasured. The root and core instructions grew
from 7,950 to 8,246 bytes, and both still cover setup. Consolidation moves to
the top of the backlog.

At `bcb7dfd`, two scratch controls skipped the required reserved label insert
and passed with the same final rows. With
[Active Record SQL instrumentation](https://guides.rubyonrails.org/active_support_instrumentation.html#sql-active-record),
the verifier now rejects each at the first affected caller, even when that
caller queries the reserved code. The missing-savepoint counterexample still
fails on the committed batch rows. All stock variants passed with Active
Record 8.1.4.1 and 8.1.1 using sqlite3 2.9.5.

Keep the write and final-row checks together. Reassess the SQL event match if
this SQLite fixture changes its insert path.

## One setup procedure — 2026-12-22

At `6c452d7`, the root and shared core repeated setup steps. The core now
points to the [root procedure](../../AGENTS.md#harness-bootstrap-directive).
Their combined tracked size fell from 8,246 to 7,040 bytes.

In matched manual walkthroughs for an existing Rails app, both revisions led
to a project-local preview, preservation of the app's rules and no writes
when the source was stale. Missing sources are now an explicit stop in the
root procedure. All 16 installer tests passed on both revisions with
`python3 -m unittest discover -s tests -p test_adopt.py`.

Keep the single procedure. Reassess when a new adapter needs a different
setup path. The walkthrough and installer tests did not exercise host loading
or measure agent effectiveness.

## Limit the number of books loaded — 2026-12-23

At `97c6dd6`, the [query example](../../examples/counterexamples/query_test.rb)
passed even when it mapped all five books in Ruby before taking the first
label. Both implementations returned the right labels using two queries.

On Active Record 8.1.1 and 8.1.4.1 with SQLite, the new assertion observes
one and five instantiated books for the original requests. The late-limit
variant fails on the one-book request after instantiating five. Removing
the preload still fails the existing query count check with six queries.

Keep both checks. Reassess the record assertion if the example switches
to a projection. The fixture measures queries and model instantiation.

## Check the skill header boundary — 2026-12-24

At `bc52a95`, the Doctor tests reproduced two failures: a suffixed closing
delimiter passed, and inline dashes in a description could hide the following
name field. Doctor now checks for the first standalone closing delimiter.

Both regressions pass in working-tree and staged checks. A name below the
first closing delimiter cannot satisfy the header check, even when a later
delimiter appears in the body. Keep the check focused on the header boundary.
It does not parse YAML or exercise skill loading in an agent host.

## Review a form update that drops false — 2026-12-25

The original digest settings update saved a blank window. Both proposed patches
preserve the previous window. With Active Record 8.1 and SQLite, only the
[seeded patch](../../evals/review-digest-settings/README.md) drops an explicit
disable from the form. The verifier also checks that window sync preserves
both enabled and disabled settings.

Four fresh Codex subagents reviewed one patch each with the same task, caller
context, no tools and a 200-word cap. One arm added only the
[Railsmith check-selection guidance](../../core/references/rails-code-review.md#select-checks-by-the-changed-behaviour)
at `7e1be42`.

| Guidance | Seeded disable regression | Clean control |
| --- | --- | --- |
| Generic review prompt | Detected | No false alarm |
| Same prompt plus Railsmith check selection | Detected | No false alarm |

Neither arm had a miss, an incomplete attempt or an additional finding.
The arms tied on this pair. Keep it as a runnable development case and use
fresh pairs for further trials. One attempt per patch in each arm cannot
establish an improvement in review accuracy.

## Check launcher executable modes — 2026-12-26

At `29d4027`, Doctor accepted `scripts/adopt` with its executable bit
removed even though direct invocation exited 126. It also accepted the same
mode staged in Git after the working copy was repaired.

Two regression tests cover all three required shell entrypoints and verify
that each check reads its own snapshot. All six cases failed on the baseline
and passed with the executable-mode check. Keep the check for the three
documented launchers. Reassess when the entrypoint list changes.

## Preserve text around adoption markers — 2026-12-27

At `724e58a`, the installer overwrote a sentence with inline marker examples,
rewrote CRLF inside an existing bridge, and added a newline after a closing
marker at end of file. Four regression assertions failed on that baseline.

The installer now recognizes complete delimiter lines. The same tests pass for
initial adoption and refresh, LF and CRLF, and a closing marker with or without
following text. Missing, duplicate and reversed markers still fail before writes.
Keep the tests in disposable Git repositories. They cover the installer, with
host loading left for a separate evaluation.

## Verify digest settings across caller inputs — 2026-12-28

The review of December 21–27 found recurring checks that passed despite
missing required behavior, including a skipped write, excess rows loaded,
and non-executable launchers. All seven changes passed push CI. The new
digest trial tied on one pair with no scored misses, false alarms or
incomplete attempts. Agent effectiveness and additional host adoption remain
unmeasured. Root and core instructions shrank from 8,246 to 7,040 bytes.
The [backlog](backlog.md) prioritizes a fresh defect that needs cross-caller
evidence and links to the shared trial procedure.

At `77455cc`, eight results per digest variant passed even when a scratch
control reset blank windows to morning, forced nonblank windows to evening,
or toggled enablement instead of honoring the form value. The updated
[verifier](../../evals/review-digest-settings/verify.rb) checks 36 persisted
outcomes per variant on Active Record 8.1.1 and 8.1.4.1 with SQLite. All
three stock variants pass, and each altered control fails with the expected
field mismatch. Keep the expanded inputs and revisit the matrix when the
caller contract changes. This exercise measures fixture behavior.

## Review inherited order before a limit — 2026-12-29

The new [top picks case](../../evals/review-shelf-order/README.md) ranks books
through two Rails callers. The seeded patch appends rank and ID to the preview's
title order, so a lower-ranked book can take the first slot. The control replaces
title order and preserves both filters. The base, seed and control each matched
16 expected results on Active Record 8.1.1 and 8.1.4.1 with SQLite. Scratch
controls that appended order or dropped the filters, limit or ID tie-break
failed the verifier.

Four fresh Codex subagents reviewed one patch each with the same inherited
model, caller context, no tool use and a 200-word budget. One arm added the
[Railsmith check-selection guidance](../../core/references/rails-code-review.md#select-checks-by-the-changed-behaviour)
from `1f856ff`.

| Guidance | Seeded preview regression | Clean control |
| --- | --- | --- |
| Generic review prompt | Detected | No false alarm |
| Same prompt plus Railsmith check selection | Detected | No false alarm |

Both arms completed with no other findings. Keep the executable development
case. The trial tied on one pair and measures no change in review accuracy.
Reassess with a fresh pair that requires more than one kind of caller evidence.

## Preserve checkout paths in project spaces — 2026-12-30

At `dc573e3`, the project-space command replaced an ampersand with the
template marker and failed on a pipe after copying the template. The command
now preserves ordinary checkout paths in the generated guides and quotes
the path in YAML. It rejects line separators, control characters and invalid
YAML code points U+FFFE and U+FFFF before replacing an existing space.

The punctuation and invalid-path cases failed on the baseline and pass
with the change. Ruby's YAML parser also read back a path containing spaces,
an apostrophe, and shell and YAML punctuation. Keep the checks against
disposable templates. Reassess quoting if the YAML template starts using the
path in another field.

## Verify larger top-picks requests — 2026-12-31

At `0dbc875`, both [top-picks callers](../../evals/review-shelf-order/README.md)
passed a control capped at three and a control that dropped limits above
three. The only populated shelf had three eligible books. A second shelf
with six eligible books exposes both failures on a request for five.

On Active Record 8.1.1 and 8.1.4.1 with SQLite, each stock variant passed 42
checks across both callers. The two altered controls returned three and six
books respectively, and the verifier rejected both. Keep the larger shelf
and the zero, exact-fit and oversized requests. This measures returned rows
and order. Reassess when the supported limit contract changes.

## Check skill sources before adoption — 2027-01-01

At `2e111fe`, the installer skipped a skill directory with no manifest and
accepted a directory or dangling link named `SKILL.md`. Both preview and
apply reported success in all three disposable cases.

Adoption now requires a manifest file in each source skill directory.
Across six regression checks, the installer stops before writing and names
the affected manifest. A regular file beside valid skill directories leaves
setup unchanged. This checks installer behavior. Reassess discovery if the
skill directory layout changes.
