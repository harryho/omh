# SITTING-ENH-<n> — what to try, and what you should see

<!--
The human's verification of the enhance tranche ENH-<n>, kept apart from the tranche close note so it stays short.
Written in the end user's words: one step per line, each with what the human should see. No
requirement ids, no process detail. The human answers "verified" or names the step that failed.
-->

| | |
|---|---|
| **Build** | `<branch>` @ `<commit>` — the first line of `git log -1 --oneline` should start with `<commit>` |
| **Start** | `<the one command that runs the app from a clean state>` |
| **Time** | <minutes — Inferred from the build and launch steps above> |

## Steps

1. <what to do> — **you should see:** <the expected result, concrete>
2. <what to do> — **you should see:** <…>

## Decided for you

The choices the roles made by the end user's practice, so the human can object to any of them:

- <decision — what it means on screen>

## Not checkable by hand

<Anything the build does that a sitting cannot trigger, and the evidence that stands for it.>

## Then

Reply **verified**, or name the step and what you saw instead. Nothing moves `main` or takes a tag
before that reply.
