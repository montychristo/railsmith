---
name: rails-production-readiness
description: Check a Rails change before release when jobs, data ownership, external effects or mixed versions could make a passing test misleading.
---

# Rails production readiness

Start with the promise made when the request succeeds. Follow it through
commit, delivery and the next read. Select only checks that could change
the implementation or release decision.

- **Handoff.** Roll back the outer transaction. Then commit and interrupt
  the handoff. Check which work is durable and which worker actually
  consumes it. A queue test adapter cannot establish restart behaviour.
- **Redelivery.** Interrupt before receipt and again after acceptance but
  before the reply. Replay the same job against a local double. Count
  effects at the receiver separately from job status. Check a distinct
  request with identical content. Document which guarantees require
  cooperation and how to reconcile an unknown result before retrying.
- **Ownership.** Load a collection, change membership through another
  instance and run cleanup. Compare a fresh read. Verify what must survive
  by ID and, for uploads, by reading the bytes after queued work completes.
- **Exposure.** Trace a synthetic marker through serialized arguments,
  logs and failed jobs. Verify the actual surfaces you claim are safe.
- **Rollout.** Check old jobs and clients against the new code and the
  previous version against the migrated schema. Identify the recovery
  point before irreversible work.

Use isolated data and local substitutes for external services. Report the
observed failure, the evidence for the fix and the untested assumptions.
Separate implementation quality from deployment risk.
