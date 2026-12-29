# Review top picks for a bookshelf

The home page and shelf preview both show top picks. Replace ID-only ranking
with highest rank first, using ascending ID to break rank ties. Apply the
caller's limit after ranking. Both callers must still return only listed books
from the requested shelf. Keep their interfaces and the ID array result.

Books have non-null `shelf_id`, `listed`, `title` and integer `rank`, and an
integer primary key. There is no default scope. Titles may sort differently
from ranks, and ranks may tie. Both callers supply a nonnegative integer limit.

Review the supplied patch against the base query and both callers. Report
actionable regressions with a location, trigger and consequence. Identify
any checks you reasoned through without running them.
