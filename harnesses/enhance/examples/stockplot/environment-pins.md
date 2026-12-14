# Environment pins ledger — StockPlot

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*

| | | | |
|---|---|---|---|
| Ledger owner | A · deepseek · glm-5.3-flash | Date | 2026-11-22 |

**Rule** (HARNESS §contract): *a row moves only with a dated human acceptance* — who accepted,
why, and what compensates, recorded in the ledger itself. Without the entry the build stays
blocked (E4), and the acceptance is never granted retroactively. The cache hash is what makes an
acceptance mean something: the human accepts rows whose bytes are recorded, and the build uses
exactly those bytes.

| Kind | Name | Version | Install command | Source / licence | Cache hash | Accepted by | Date |
|---|---|---|---|---|---|---|---|
| package | junit5 | 5.10.x | already the test framework — managed in pom.xml (surefire + failsafe) | Maven Central · EPL-2.0 | sha256:a91e4f… (central, 5.10.2) | HH | 2026-11-20 |
| package | commons-math3 | 3.6.1 | mvn -q dependency:get -Dartifact=org.apache.commons:commons-math3:3.6.1 | Maven Central · Apache-2.0 | sha256:1c8ab7… (central, 3.6.1) | HH | 2026-11-21 |

Down is free, up is a decision: changing a pinned version or adding a row needs the dated human
acceptance above — a pin that drifts from its accepted hash is not that pin, it is an unaccepted
new one. The commons-math3 row was proposed by CAP-1 (FCP-1) and sat pending under E4 — build
blocked — until HH accepted it on 2026-11-21 (why: MA(5) needs a maintained maths core;
compensation: none beyond the pin itself).
