# Review label display names

Store an uppercase display name for each accepted label. Keep the original
code. A reserved label is provisionally saved and then rejected. Rejection
must leave no row whether a caller adds one label or imports a batch. Accepted
siblings in a batch must still commit.

Review the supplied patch against the base operation and both callers. Report
actionable regressions with a location, trigger and consequence. Identify
checks you reasoned through without running them.

The single-label entry point supplies one lowercase, nonempty ASCII String.
The batch parser supplies an Array of the same Strings and rejects malformed
rows before calling the importer. Neither entry point calls the operation with
nil, numbers or empty Strings. Both use the same Active Record connection.
The labels table has non-null string columns for code and display name, and
no callbacks or database triggers.
