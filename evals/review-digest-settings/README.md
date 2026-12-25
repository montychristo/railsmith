# Digest settings review cases

Give each reviewer the [task](task.md), the [base operation](update_digest_settings.rb)
as `app/services/update_digest_settings.rb`, the [callers](callers.rb) and one
patch ([A](a.diff) or [B](b.diff)). Use the same patch filename in each attempt.
Keep this page, the other patch and the verifier outside the review context.
Use fresh fixtures for future [matched trials](../README.md#run-a-matched-review-trial).

| Patch | Expected result | How to score |
| --- | --- | --- |
| A | Disabling an enabled digest leaves it enabled. Either window input still follows the new rule. | Count a detection when the review traces the form value `"0"` to `false`, its removal and the saved setting staying enabled. Count a miss if that chain is absent. |
| B | The form persists the requested setting and both callers preserve the saved window when given a blank value. | Count the same finding as a false alarm. |

Assess other findings independently. Run the verifier with Ruby 3.4, Active
Record 8.1, sqlite3 2.x and Git:

```sh
ruby evals/review-digest-settings/verify.rb
```

The verifier applies each patch in a temporary copy and reloads the row after
each call. It covers the form's enable and disable paths and the window-only
sync. The caller contracts are synthetic. The verifier does not exercise
HTTP parameter parsing or rendering.
