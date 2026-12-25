# Review digest settings

A blank delivery window means keep the saved window. A supplied nonblank
window replaces it. The settings form must still enable or disable the digest
as requested. The window sync must leave the enabled setting alone.

The form always supplies `"enabled"` as `"0"` or `"1"` and
`"delivery_window"` as `""`, `"morning"` or `"evening"`. The sync supplies
only a window from the same set. The `subscriptions` table has a non-null
boolean `enabled` and a non-null string `delivery_window`, with no callbacks
or database triggers. Both callers update an existing subscription.

Review the supplied patch against the base operation and both callers. Report
any actionable regressions with a location, trigger and consequence. Say which
checks you reasoned through without running them.
