# PixieLib Promoted Work

**Document ID:** GLOBAL-TODO

**Schema version:** 1

**Kind:** roadmap/status

**Lifecycle:** current

**Subject:** accepted work, status, dependencies and links to roadmap acceptance

**Surface:** work-scheduler

**Boundary:** global

**Authority role:** scheduler

**Mutation:** authored

**Indexing:** include

**Last promotion decision:** 2026-10-28

## Purpose and admission rule

This file owns the active work queue, dependencies and execution gates.
The roadmap owns rationale, outcomes, accepted scope and acceptance criteria.
Entries link to those criteria instead of maintaining a second copy. It does not hold ideas
([`docs/proposals/`](docs/proposals/README.md)), direction
([`ROADMAP.md`](ROADMAP.md)), or completion narratives
([history](docs/history/README.md) and the [legacy archive](docs/archive/README.md)).

An entry whose scope is large, or that decomposes into many small tasks, keeps
one entry here and its breakdown in [`TASKLIST.md`](TASKLIST.md). The rules are
in the [documentation policy](docs/governance/documentation-policy.md#scheduling-todomd-and-tasklistmd).

Unchecked or `promoted` entries are not automatically authorized to start; an
entry may keep an explicit gate after promotion.

## Current promoted work

None recorded since 2026-10-28. The documentation reorganization on 2026-11-06
introduces no new product task or acceptance decision.

## Completed outcomes

Use the [history index](docs/history/README.md) for delivered work, original
planning records and evidence limits. Library qualification, publication and
downstream consumer adoption retain their separate scopes.


<!-- vaw-tracking:1 -->

## PXL-EVENTS-ADOPTION-T001

**Work ID:** PXL-EVENTS-ADOPTION-T001
**Parent:** [PXL-EVENTS-ADOPTION-R001](ROADMAP.md#pxl-events-adoption-r001)
**Status:** completed
**Evidence:** [Qualified preparation](docs/modules/events/ADOPTION-EVIDENCE.md#qualified-preparation).
**Acceptance:** A1: prepare and qualify the bounded change set and recovery rehearsal.
**Child report:** none

Owner instruction, 14/11/2026 (English translation): "Prepare real adoption of
Events in PixieLib, aligning docs, profiles, bindings and the eight packages.
Validate the workspace and rehearse recovery without migrating. Preserve records,
frozen campaigns and the old VAW. Stop if a VAW failure occurs."

## PXL-EVENTS-ADOPTION-T002

**Work ID:** PXL-EVENTS-ADOPTION-T002
**Parent:** [PXL-EVENTS-ADOPTION-R001](ROADMAP.md#pxl-events-adoption-r001)
**Status:** completed
**Evidence:** [Actual adoption](docs/modules/events/ADOPTION-EVIDENCE.md#actual-adoption).
**Acceptance:** A2-A3: separately authorized application, actual post-adoption checks and preserved recovery.
**Child report:** none

The separate migration gate was satisfied by the owner on 14/11/2026 for the
canonical-root transition. The earlier preparation instruction retains its
original no-migration scope. No TASKLIST is needed for this bounded grouping.
