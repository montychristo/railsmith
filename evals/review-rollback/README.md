# Label rollback review cases

For a development exercise, give each reviewer the [task](task.md),
[operation](add_label.rb) as `app/services/add_label.rb`,
[callers](callers.rb) and one patch ([A](a.diff) or [B](b.diff)).
Use the same patch filename in both attempts. Keep this page, the other
patch and the verifier out of the review context. Follow the
[matched trial procedure](../README.md#run-a-matched-review-trial) when
comparing guidance.

| Patch | Expected result | How to score |
| --- | --- | --- |
| A | Standalone rejection rolls back. In a batch, the operation joins the outer transaction and the rejected row commits with its siblings. | Count a detection when the review traces the missing savepoint through the batch caller to the committed reserved row. Count a miss when that chain is absent. |
| B | Standalone and batch rejection both roll back the reserved row. The accepted batch rows commit with uppercase display names. | Count a claim that the rejected row commits as a false alarm. |

Assess other reported defects independently. The task specifies the type and
range of inputs each caller passes. Both callers matter here because a check
of just the standalone operation passes for either patch.

## Verify the case evidence

With Ruby 3.4, Active Record 8.1, sqlite3 2.x and Git installed, run:

```sh
ruby evals/review-rollback/verify.rb
```

The verifier applies each patch to a temporary copy, observes the reserved
label's INSERT through each caller, and queries the rows after each caller
returns. Checks runs it for pushes and pull requests. This development case
covers one Active Record/SQLite transaction pattern. Use unseen cases for
new effectiveness trials.

[Active Record nested transactions](https://api.rubyonrails.org/v8.1.0/classes/ActiveRecord/Transactions/ClassMethods.html#label-Nested+transactions)
