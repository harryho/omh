# Environment pins ledger — <project>

| | | | |
|---|---|---|---|
| Ledger owner | A · <provider> · <model> | Date | <date> |

**Rule** (HARNESS §contract): *a row moves only with a dated human acceptance* — who accepted,
why, and what compensates, recorded in the ledger itself. Without the entry the build stays
blocked (E4), and the acceptance is never granted retroactively. Write the row the day the
dependency is first needed, not the day the build trips over its absence — the cache hash is
what makes an acceptance mean something: the human accepts rows whose bytes are recorded, and
the build uses exactly those bytes.

| Kind | Name | Version | Install command | Source / licence | Cache hash | Accepted by | Date |
|---|---|---|---|---|---|---|---|
| <package / backend / dataset> | <name> | <version> | <exact command> | <source + licence> | <hash> | <who> | <date> |
|  |  |  |  |  |  |  |  |

Down is free, up is a decision: changing a pinned version or adding a row needs the dated human
acceptance above. A pin that drifts from its accepted hash is not that pin — it is an
unaccepted new one.
