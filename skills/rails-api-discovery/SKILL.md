---
name: rails-api-discovery
description: Find an idiomatic operation in the application's installed Rails version before adding custom code.
---

# Rails API discovery

Start with the observable contract. What object already owns the operation?
Keep the caller's scope, ordering, failure semantics and version constraints.

Read a nearby caller and the relevant locked gem. Check the receiver's
public methods, including inherited methods and mixins. In an isolated test
you can use `receiver.public_methods.grep(/.../)` and
`receiver.public_method(:name).source_location` to locate Ruby source.
Read the defaults and examples next to the implementation.

Try the public operation against the normal case and one counterexample.
For instance, does a quota reset a whole period at once or release one slot
when one request expires? Stagger the requests so the answers differ.

Prefer the simplest operation that satisfies both cases. If it falls short,
explain the difference and keep the regression test with the application.
Avoid adding a framework call just to make an implementation look idiomatic.
