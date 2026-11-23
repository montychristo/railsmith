# Improvement backlog

Ordered by useful outcomes, not a promise to manufacture one commit per row.
Reorder after evidence; keep accepted work in experiments rather than duplicating
the same instructions across documents.

| Order | Improvement | Acceptance evidence |
| --- | --- | --- |
| 1 | Extend matched review trials beyond the smoke case | Use fresh cases with explicit contracts and caller context. Hold model, tools and budget fixed across arms. Report detections, misses, false alarms and incomplete attempts per case. |
| 2 | Reduce instruction overhead | Measure loaded bytes and repeated guidance, remove duplication, rerun motivating and counterexample cases. Report token savings only when measured. |
| 3 | Verify adoption in additional agents | Disposable project fixtures; preserve existing instructions, resolve supporting references, document actual host/version evidence. No personal config changes. |

The [23 November review](experiments.md#rsi-013--2026-11-23--verify-both-rollback-callers)
kept matched trials first after a tied smoke trial and moved context reduction
ahead of additional host adoption. The published cases are for development.

Choose the next item from observed failures or missing value.
Any item may be split, retired or replaced. Automation may improve its checks;
it may not grant itself broader access or relax publication safeguards.
