# The second request that breaks a passing test

Ask your agent to predict the result **before** it writes the fix. Try this
on a real change in your own app.

> Follow one existing caller. Find a sequence where the obvious fix would
> pass a normal test but give the user the wrong result. Write down the
> expected result and explain which requirement it comes from. Exercise
> the sequence on the original and changed code where practical. Keep the
> regression test and tell me what you still haven't verified.

## One request expires

Allow three searches in any rolling minute. A burst of three succeeds, a
fourth fails, and a request after a long pause succeeds. A fixed-minute
counter passes that test too.

| Seconds | Request | Fixed minute | Rolling minute |
| ---: | --- | --- | --- |
| 0 | First | Allow | Allow |
| 30 | Next two | Allow both | Allow both |
| 59 | Fourth | Refuse | Refuse |
| 60 | Fifth | Allow | Allow |
| 60 | Sixth | Allow | Refuse |

At second 60 the first request expires. Both requests at second 30 still
count. A fixed reset is fine if that's the contract. Ask which rule applies.

Run the [Ruby example](window_test.rb) with Ruby 3.4 and Minitest.

```sh
ruby examples/counterexamples/window_test.rb
```

To see the regression, substitute `FixedMinute.new` for `RollingMinute.new`
in the staggered test's final assertion. The burst test stays green.
This example uses one reader and a deterministic clock. Verify concurrency,
per-user scope and expiry against your real cache before relying on it.

## A restored note disappears

An archive entry records a past action. Deleting that entry must leave a
restored note readable. Deleting the note permanently must remove its history.

The [Active Record example](history_test.rb) runs both ownership policies
on the same schema. Both delete the entry. The intentionally broken control
also deletes the note. A test that checks only the entry count misses the
data loss. The corrected case reads the original ID and body again.

Use Active Record 8.1, SQLite3 2.x and Minitest. The database lives in memory.

```sh
ruby examples/counterexamples/history_test.rb
```

For the regression, give `ArchiveEntry` the same `dependent: :destroy` option
as `OwningEntry`. The restored note can no longer be found. Check the
[Rails association guide](https://guides.rubyonrails.org/v8.1/association_basics.html)
and the actual lifecycle in your app. If a file is involved, read the bytes
after cleanup. A surviving row alone proves little about the storage service.

## Two queries can still load too many books

The [book label example](query_test.rb) returns the requested titles and
shelf names in two queries. Moving the limit after mapping in Ruby preserves
the labels and query count, but a request for one book instantiates all five.
The test also counts book records using Rails'
[`instantiation.active_record` event](https://guides.rubyonrails.org/v8.1/active_support_instrumentation.html#instantiation-active-record).

```sh
ruby examples/counterexamples/query_test.rb
```

To reproduce the failure, remove `.limit(count)` and append `.first(count)`
after the `map` block. The assertion reports five instantiated books for a
limit of one. This measures model instantiation on the fixture, with no
latency or memory measurement.

## Apply this elsewhere

- [Discover the installed API](../../skills/rails-api-discovery/SKILL.md) when a Rails default might solve the task.
- [Trace the feature](../../skills/rails-feature/SKILL.md) when different users or clients could see different results.
- [Check release risks](../../skills/rails-production-readiness/SKILL.md) when a successful request starts work elsewhere. Try the [lost reply example](../job-redelivery/README.md).

The tests deliberately reproduce both outcomes. They pass when the failure
is observable and the proposed behaviour holds. These are original teaching
examples. See the [local experiment](../../docs/rsi/rails-counterexamples.md)
for the evidence and its limits.
