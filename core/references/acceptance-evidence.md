# What would prove this change works?

Use the acceptance criteria from the request, plan or PR. For each one,
name an observable result and the smallest check that could refute it.
Keep the same criteria through review. Flag a missing decision or changed
scope instead of quietly weakening a requirement.

## A list that looks right but runs extra queries

Show each book with its shelf. Loading more books must not add a query per
book. Use different shelves so the same cached row cannot hide the problem.

Run the [standalone test](../../examples/counterexamples/query_test.rb) from
Railsmith with Ruby 3.4, Active Record 8.1, SQLite3 2.x and Minitest.
It uses an in-memory database.

```sh
ruby examples/counterexamples/query_test.rb
```

Two short lines are enough for the handoff after a successful run.

| Expected result | Evidence from the same test |
| --- | --- |
| Each book shows the right shelf | The ordered pairs match the seeded titles and names for one and five books. |
| Shelf lookups stay bounded | [`assert_queries_count`](https://api.rubyonrails.org/v8.1/classes/ActiveRecord/Assertions/QueryAssertions.html) counts two queries in both cases. |

Try removing `.preload(:shelf)` in a disposable copy. The labels still
match. A single book still takes two queries. Five now take six. The exact
count belongs to [this preload strategy](https://guides.rubyonrails.org/v8.1/active_record_querying.html#preload).
A join might need only one. If the ticket also asks for faster page loads,
mark that **unverified** until there are comparable timings.

## Optional checks

Keep the app's required checks. Only add these when requested or required
by the project. Use the app's locked tools and isolated test data.
Don't install gems, enable hooks or start background jobs as a side effect.

- **Would the test catch a plausible bug?** Try one deliberate fault in a
  disposable copy and check it fails for the expected reason. For deeper
  coverage with [Mutineer](https://github.com/davidteren/mutineer) already
  configured, target the changed model, for example
  `RAILS_ENV=test bundle exec mutineer run app/models/book.rb --rails`.
  Inspect surviving changes for observable differences before adding tests.
- **Could rendering hide an N+1?** If the app uses
  [Prosopite](https://github.com/charkost/prosopite), exercise the affected
  request with several distinct parents. With its Minitest assertions loaded,
  use `assert_no_n_plus_one_queries { get books_url }`. Check the response
  actually includes the expected books too.
- **Does a mistake keep coming back?** Prefer a regression test for behaviour.
  For a repeated syntax rule, consider an existing lint check or a
  [custom RuboCop cop](https://docs.rubocop.org/rubocop/latest/development.html)
  with one failing example and one valid exception. Keep wider checks for
  slow or flaky tests in a separate maintenance task.

Adapted from the approach to acceptance criteria and automated checks in
[Brandon Casci's Rails write-up](https://www.brandoncasci.com/2026/12/16/how-i-configure-a-rails-app-to-be-managed-by-ai.html).
