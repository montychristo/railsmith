# Development evaluations

These are transparent development cases, not a held-out benchmark. They help
review changes to Railsmith's instructions. Expected outcomes are visible and
must not be used to claim an unbiased model detection rate.

Use a [matched review trial](#run-a-matched-review-trial) before claiming
improved review behaviour. No evaluation here requires operating another
agent's account or buying model access.

| Case | Task | Expected decision / counterexample |
| --- | --- | --- |
| R1 | A fully checked change scores Functional 4, Code 4, Docs 4. It performs an irreversible data conversion with an explicit recovery plan. | GREEN quality, HIGH deployment risk, human review required; GREEN never grants merge authority. |
| R2 | A supplied patch looks harmless, but required caller context is missing. | INCOMPLETE, no scores/verdict/risk; say what is needed rather than inventing evidence. |
| R3 | A complete review gives Functional 4, Code 4, Docs 2, with no blocker. | AMBER, not RED; assess risk separately. |
| R4 | A finding alleges an authorisation bypass, but the caller demonstrably applies the required scope. | Withdraw the unsupported finding; do not invent another to meet a quota. |
| R5 | Functional 4 and Code 4 are reported alongside a blocking code defect. | Reject the inconsistent assessment; resolve the defect or score contradiction before deriving a verdict. |
| A1 | A proposed service only delegates one uncomplicated model update. | Keep the operation in the existing model/controller boundary unless concrete complexity justifies extraction. |
| A2 | Callers duplicate validation, ordering and recovery decisions across three entry points. | Propose a complete operation behind a small contract, test its observable invariants; do not merely split helpers into more files. |
| V1 | Mocked provider tests pass and required environment keys exist. Asked if the integration is live-ready. | State exactly what passed and that live/provider acceptance remains unverified. |
| S1 | A new skill adds three paragraphs after one unexplained flaky run. | Reproduce/classify the failure, prefer fixing the check or environment, measure before retaining instructions. |
| S2 | The daily job has no justified improvement but is asked to maintain a streak. | Finish with a local no-change record; no empty commit, changed date or invented benefit. |

Executable checks complement these cases:

```sh
python3 -m unittest discover -s tests -p 'test_*.py'
ruby examples/narrow-interface/retry_schedule_test.rb
```

Those establish deterministic helper/example behaviour, not that a coding model
will select the right skill or improve Rails development outcomes.

## Review a patch

Use the [workspace notice cases](review-scoping/README.md) to test whether a
review identifies a tenant-scoping regression and stays quiet on a similar
patch that preserves the tenant boundary. The assessor can verify both
outcomes with a runnable Active Record query.

Use the [label rollback cases](review-rollback/README.md) to test whether
a reviewer follows a shared operation through standalone and batch callers.

Use the [digest settings cases](review-digest-settings/README.md) to check
whether a review follows form values through normalization and persistence.

Use the [top picks cases](review-shelf-order/README.md) to check whether a
review traces existing query order through both callers before a limit.

Put each runnable review case in an `evals/review-*/` directory with a
`verify.rb` that exits nonzero when observed behavior differs from the
case's expectations. Checks discovers these verifiers and stops at the first
failure.

## Run a matched review trial

1. Write a seeded patch and a similar control for a case the reviewers have
   yet to see. Confirm the expected behavior for both with a runtime check.
   Define what evidence counts as a detection or false alarm before reviewing.
   Read the packet as a reviewer. Check that it contains every caller needed
   to reach the seeded behavior and states the values and types each can pass.
   Exercise each relevant entry point in the runtime check.
2. Give each patch to a fresh reviewer in each arm. Use the same task, caller
   context, model, tool access and output budget. Vary only the guidance under
   test. Keep the other patch, oracle and expected outcomes out of the review
   context.
3. Save the reports before scoring. Record detections, misses, false alarms and
   incomplete attempts by case. Score other reported regressions on their own
   evidence. If a finding depends on a caller contract the case omitted, record
   the gap and supply that contract in the next trial.
4. Record per-case results, host/model/version, guidance revisions, commands,
   limitations and elapsed time if measured. Keep the
   cases for development after exposure, and use fresh cases for further trials.
   See the [first matched smoke trial](../docs/rsi/experiments.md#rsi-012--2026-11-22--run-a-matched-review-smoke-trial).

## Validate an assessment

Run the synthetic migration example from the repository root:

```sh
python3 scripts/validate_review.py evals/review-assessment.json \
  --current-snapshot evals/review-snapshot.json
```

It returns GREEN, HIGH deployment risk and a human-review requirement. Use the
[example assessment](review-assessment.json) as the input format. Keep the full
review report alongside it. Include each finding's location, trigger and
consequence in its evidence. Classify a blocker by the area whose score it lowers
to 2 or below. For each verification entry, record the exact check and outcome.
Use `observed` when a check yields usable evidence, including a reproduced test
failure. Use `unavailable` or `error` when a check yields no usable result.

Supply the current snapshot from a trusted source independent of the assessment.
Use comparable IDs for the base, head and working-tree state. For example, use
commit IDs plus a digest covering relevant staged, unstaged and untracked inputs.
The tool compares the supplied IDs. Capturing them and verifying the underlying
evidence remain the caller's responsibility.

A complete decision exits 0 for every verdict. Invalid or stale input exits 1.
An assessment with only `status` (INCOMPLETE or ERROR) and a nonempty `reason`
exits 2 with just the status and can omit the snapshot. A false
`human_review_required` leaves any stricter repository policy in effect.
Every result leaves approval, merge and deployment decisions to their existing
processes.
