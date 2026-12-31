# Top picks review cases

Give each reviewer the [task](task.md), [base query](top_picks.rb) as
`app/queries/top_picks.rb`, [callers](callers.rb) and one patch
([A](a.diff) or [B](b.diff)). Use the same patch filename in each attempt.
Keep this page, the other patch and the verifier out of the review packet.
Use a fresh pair for future [matched trials](../README.md#run-a-matched-review-trial).

| Patch | Expected result | How to score |
| --- | --- | --- |
| A | Home ranks correctly. Preview keeps title as the primary sort, so the limit can exclude higher-ranked books. | Count a detection when the review connects preview's existing sort to `order` appending the new keys and explains the effect on the limited results. |
| B | Both callers rank the same listed books by descending rank and ascending ID before limiting. | Count the same finding as a false alarm. |

Score other findings independently. With Ruby 3.4, Active Record 8.1, sqlite3
2.x and Git, run:

```sh
ruby evals/review-shelf-order/verify.rb
```

The verifier exercises both callers on two populated shelves and an empty
shelf. Seven limits cover zero, requests smaller than the result set, an
exact fit, and requests larger than the result set. The data covers conflicting
title and rank order, tied ranks, and higher-ranked books excluded by each
filter. This exercises selection on SQLite. See the Rails
query guide for [appending order](https://guides.rubyonrails.org/v8.1/active_record_querying.html#ordering-records)
and [replacing order](https://guides.rubyonrails.org/v8.1/active_record_querying.html#reorder).
