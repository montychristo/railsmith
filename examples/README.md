# Worked examples

Small, runnable examples make the guidance reviewable. Each example states its public contract, tests the important behavior and names what remains outside its evidence.

- [Counterexamples](counterexamples/README.md) distinguish two quota policies and catch a restored note disappearing during history cleanup.
- [Book labels and query counts](../core/references/acceptance-evidence.md) show how a list can display the right data while making a database query per row.
- [A narrow interface with deep tests](narrow-interface/README.md): a pure Ruby retry schedule, separated from Rails jobs, clocks and external requests.
- [Database uniqueness under contention](database-contention/README.md) shows the race in check-then-insert and tests a composite unique index on PostgreSQL.
- [Job redelivery after an uncertain write](job-redelivery/README.md) tests a durable claim that prevents a second non-idempotent submission.
- [Turbo Drive form submission](turbo-form/README.md) tests draft retention after a validation error, then follows the corrected form to the saved note.
