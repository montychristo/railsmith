---
name: rails-feature
description: Implement a Rails change across existing callers and test the edge of the user-visible contract.
---

# Rails feature implementation

Follow one real request to the last observable effect. Identify the existing
Rails convention and each caller whose behaviour must survive the change.
State the expected result before changing code.

Pick the **one sequence most likely to expose a mistake**. Change one fact at
a time. Use the relevant example or construct a more revealing one.

- **Visibility.** Publish a record with a private discussion. As a second
  user, check both the rendered page and the data returned by direct requests.
  If the ticket leaves visibility undecided, preserve existing restrictions
  and surface the decision before expanding access.
- **Writes.** Preview a value, change it through another connection, then
  perform the operation. Check the final value from a fresh read. Include a
  rollback if the operation schedules work or affects another record.
- **History.** Restore an item, delete its obsolete history and reopen it
  through its original link. Check identity and contents. Separately exercise
  permanent deletion of an item with no surviving owner.
- **Language.** Create an unnamed record and one whose author typed the
  default label. Switch languages twice. Verify which text is translated
  and which text belongs to the author. Keep submitted machine values stable.
- **Compatibility.** Give a new setting a non-default value. Exercise the
  old client or an existing queued message and compare the public fields
  with the previous contract. New readers and writers can share the same bug.

Use the application's test framework. Where practical, run the example
against the original and proposed code to distinguish existing problems
from regressions. Preserve existing assertions, run the affected suite
and report what remains unverified. Keep unrelated fixes separate.
