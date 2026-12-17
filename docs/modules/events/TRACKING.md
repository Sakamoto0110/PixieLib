# Events tracking adoption

**Document ID:** EVENTS-TRACKING-GUIDE

**Schema version:** 1

**Kind:** guide

**Lifecycle:** current

**Subject:** explicit Events scope, native discovery, record ownership and activation boundary

**Surface:** guide

**Boundary:** events

**Authority role:** non-normative

**Mutation:** authored

**Indexing:** include

## Scope and activation

This guide defines the prepared Events adoption. Its presence does not prove that
production selected the new profile. Resolve the actual project and workplace
before work. ROADMAP and TODO remain the only planning owners; optional TASKLIST
decomposes a large TODO without creating another hierarchy. Current technical
[contracts](REFERENCE.md), source, releases and other modules are unchanged.

## Native entry

From the project root in PowerShell 7:

```powershell
./operations/documentation.ps1 -Action resolve -Agent codex
./operations/documentation.ps1 -Action show -Name void-documentation -Agent codex
./operations/documentation.ps1 -Action check-docs -Agent codex
./checkdocs.ps1 -Workspace -IncludeUntracked
```

Use `-Agent claude` for the other adapter. Read the discovered project skill and
the void.planning/1 and void.documentation-records/1 contracts. The entry selects
the canonical workplace activation, checks the entire package inventory and both
binding levels, then derives this guide and `tracking.json` from the project profile.
It has no embedded installation path or fixed profile revision. A previous profile
without these routes reports that tracking is not selected; do not repair bindings
or silently fall back to another checkout. Standalone library builds remain independent.

The legacy checker remains the project's existing checker. Workspace validation
requires all declared peer/parent scopes. Include new files explicitly or with
IncludeUntracked; staging is not a validation prerequisite. Native tracking checks
do not replace this broader check. Neither checker accepts runtime or publication.

## Records and completion

FINDINGS records suspicion; ISSUES records confirmed problems. They do not schedule
work automatically. The two fixed legacy issues stay unchanged before the opt-in
marker. No finding or defect is invented for coverage.

Tasks and TODOs update local status individually. A complete tasklist reports once
to its TODO; a complete TODO group reports once to its roadmap item. Verify the
parent's own acceptance. Keep prior report identities and original criteria.
When reopening work, append a HISTORY correction retaining the retired report and
membership before replacing its active reference. A later completion gets a new ID.

At the first actual roadmap closure, create module HISTORY with its first entry,
select it as kind history in `tracking.json`, and add its discovery routes. HISTORY
preserves objective, criteria/dispositions, baseline, evidence and limitations.
An optional CHANGELOG entry uses the same change ID, work and minute including UTC
offset; add that surface to the selection and index when created. A History field
is exactly one local entry link. Create FINDINGS with its first observation and
select/index it then. These on-demand files are intentionally absent before an
actual event; absence is not proof that no problem exists. Keep all earlier archive
and standalone closure owners intact. Do not copy experiment closures into production.

## Freeze and recovery

Campaigns stay frozen. Automatic nesting was a preventive risk hypothesis, not an
observed incident. Rare long stress, fault-recovery and leak-detection uses did not
justify the risk of parallel planning, ambiguous records and finalizer activation.
Any future redesign needs explicit approval and safeguards against nesting.

Recovery restores selected configuration and bindings after comparing their exact
recorded values. It preserves documentation, new records and later evidence; it does
not roll history back. The previous package set and new reader remain available.
If tracking is not selected after recovery, suspend new-scope writes until an
explicitly qualified selection is restored. Recovery grants no publication authority.
