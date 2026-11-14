# Documentation Policy

**Document ID:** GLOBAL-DOCUMENTATION-POLICY

**Schema version:** 1

**Kind:** reference

**Lifecycle:** current

**Subject:** authority, lifecycle, ownership, scheduling, archiving, and commit rules for PixieLib documentation

**Surface:** policy

**Boundary:** global

**Authority role:** normative

**Mutation:** authored

**Indexing:** include

This policy defines where each kind of PixieLib fact is owned and how documents
move between states. The structural vocabulary lives in the
[documentation schema](../schemas/documentation-schema.json); this policy owns
the meaning of that vocabulary.

The model is derived from the PixieEngine documentation policy and schema
(schema version 1, observed 2026-10-12 at PixieEngine `46ee6aa`), with the .NET
additions PixieInspector made to them (observed the same day at PixieInspector
`25d56df`); both are partial derivations of the NekoLib model that Void Agent
Workplace extracted. The derivation and every intentional difference are
recorded in the [schema index](../schemas/README.md). None of those projects is
an authority over this repository. The workspace owns shared governance and
external project profiles; PixieLib retains its source, contracts, planning and
evidence. Machine-local bindings route configuration and are not durable authority.

## Authority

The [Pixie workspace policy](../../../../.governance/workplaces/void-workplace/docs/governance/documentation-policy.md)
is the adopted parent for shared constraints and cross-project coordination.
Its applicable rules take precedence within that scope. PixieLib retains its
source, public API, layout and numeric contracts, build wiring, product acceptance
and local work. A peer contract governs the dependency it defines; consuming it
does not give that peer parent authority over unrelated PixieLib decisions.
The [filesystem map](../../FILESYSTEM.md) provides the short reading route.

An unavailable parent is unresolved context, not a waiver. The existing
[direct-main commit rules](#commits) and [owner release procedure](#releases)
remain local specializations. Workspace documentation adoption does not authorize
new PixieLib product work, publication or a change to those procedures.

Every fact has exactly one owner. Other documents may summarize a fact and link
to its owner; they must not maintain a competing mutable copy.

| Fact | Owner |
|---|---|
| Implemented behavior | Current source code |
| C++ targets, options, compile definitions, and the pinned GLM | `cpp/CMakeLists.txt` and `cpp/tests/CMakeLists.txt` |
| Product version (four components) | Root `version.json`; the package `Version` is derived from it |
| C# targets, references, package references, and the package metadata | Each project file (`*.csproj`) under `dotnet/` |
| C# solution membership | `dotnet/PixieLib.slnx` |
| Continuous integration and publication | `.github/workflows/ci.yml` and `.github/workflows/publish.yml` |
| Dependencies (toolchain, libraries, packages), versions, status, and candidates | Root `DEPENDENCIES.md` |
| Public API | The public headers of the C++ side and the compiled assembly of the C# side; no accepted API baseline exists yet |
| The layout of every type both languages share, and the semantics both sides repeat | `docs/layout.md` |
| Module technical contract | `docs/modules/<boundary>/REFERENCE.md` |
| Module routing and identity | `docs/modules/<boundary>/MANIFEST.md` |
| Overall picture, rationale, phase outcomes, acceptance criteria, guardrails and freezes | Root `ROADMAP.md` |
| Accepted work, status, ordering, dependencies and execution gates | Root `TODO.md` |
| Optional decomposition of a large promoted `TODO.md` entry into tasks | Root `TASKLIST.md`, when needed |
| Unpromoted ideas | One record per file under `docs/proposals/` |
| How to build, check, and release a change | `docs/development.md`, under the commit rules below |
| Confirmed defects | Module `ISSUES.md` |
| Unconfirmed observations | Module `FINDINGS.md` |
| Evidence requirements | Module `VALIDATION_REQUIREMENTS.md` |
| Executed evidence | Canonical reports, recorded runs and original archive records; indexes link to those owners |
| Completed outcomes and acceptance dispositions | Module `HISTORY.md` in explicitly adopted tracking scopes; existing `docs/history/` closures retain their original ownership |
| Legacy chronology, completed work, superseded state and dated rationale | `docs/archive/`, preserved at its original baselines |
| Documentation structure and vocabulary | `docs/schemas/documentation-schema.json` |
| Open questions and answers before promotion | `.local/` (unversioned; never authority) |
| VAW coordination records: workflow state, checkpoints, premises, validation | `.local/vaw/` (unversioned; never authority) |

Generated output is never authority and is never versioned: `bin/`, `obj/`, and
the CMake build directories.

## The layout contract

PixieLib is one library in two languages. [`docs/layout.md`](../layout.md) owns
what makes the two sides one: the fields, order, and size of every shared type,
and the rules both sides follow so that the same data means the same thing and,
where the contract says so, gives the same bits. It is global because every
module depends on it. A module's `REFERENCE.md` links to the rows and rules
that concern it and does not copy them. Source comments cite it as
`docs/layout.md`.

## Scheduling: `TODO.md` and `TASKLIST.md`

The workspace adopts ROADMAP -> TODO -> optional TASKLIST. ROADMAP owns the
big picture, rationale, phases and acceptance criteria. TODO records accepted
work needed to achieve those outcomes. TASKLIST decomposes only large items;
children reference their parent and do not expand its scope. Owner instructions
can authorize work; record the accepted scope without creating another queue.

For an explicitly adopted tracking scope, HISTORY owns a new roadmap closure.
Preserve the objective, rationale, criteria, their dispositions, related work IDs,
planning baseline and evidence. A CHANGELOG entry, when useful, describes the same
event with the same change ID, work and minute including UTC offset. One task or
TODO completion updates local state only. A complete tasklist reports once to its
TODO; a complete TODO group reports once to its roadmap item. Parent acceptance
remains separate from child completion. Small TODOs do not require a TASKLIST.

Preserve completed identities and link targets. Lists may be reduced only while
the original work identity, incoming links and planning baseline remain available.
Existing standalone closures under `docs/history/` and all archive entries retain
their original bodies, dates, IDs, evidence and owners. Unadopted scopes retain
their current format until separately selected. Never invent missing legacy
parentage, a Git commit or minute precision.

The first selected scope is Events; its [adoption guide](../modules/events/TRACKING.md)
defines paths and activation boundaries. Historical records before the opt-in
marker retain their original contracts. A structural check is not product acceptance.

## Dependencies

`DEPENDENCIES.md` lists every dependency: toolchain, libraries, and packages.
Each one has a status observed on the file's `Last checked` date:

- `ok`: present where it is consumed, at a current or deliberately pinned
  version;
- `outdated`: present, but a newer release exists and the gap matters;
- `not-installed`: not present yet.

A suggested dependency stays under candidates until the owner adopts it. A
status is an observation from its date, not a guarantee; recheck before a
version change. The build and project files own the wiring: which target or
project uses which dependency, at which version. `DEPENDENCIES.md` records why
and the status.

## Unversioned working documentation: `.local/`

`.local/` holds working notes, execution state, retained evidence and recovery
material that are deliberately not versioned. Ignored does not mean disposable:
preserve evidence, logs and recovery material until explicit cleanup authorization
establishes their disposition. Questions, such as those in
`.local/decisions/open-questions.md`, are numbered so the owner can answer by number.
After an answer, an item is either promoted, expanded into `TODO.md`, recorded in
`ROADMAP.md`, turned into a proposal, or discarded under the authorized scope.

`.local/` is never authority, and versioned documents never link into it,
because a clone does not contain it. An answer that shapes code, structure, or
direction must be promoted to a versioned owner; an unpromoted answer is not a
repository fact.

A session in a disposable environment, such as a cloud container, loses
`.local/` when the environment ends. There the questions are asked in the
conversation, numbered the same way, and each answer is promoted as soon as it
is given.

## Archive

`docs/archive/` preserves the earlier chronology and imported provenance.
Its records and router keep their original identities, bodies and baselines.
The [history index](../history/README.md) routes completed outcomes to those
records without copying them.

For new completions in an adopted scope, use its HISTORY owner. Existing standalone
closures under `docs/history/` remain valid historical owners.
Preserve intent and outcome, link canonical evidence and record the planning
commit. Do not copy complete TODO/TASKLIST sections or create separate decision,
promotion and completion records for the same fact. Important nested decisions
belong in the closure or remain linked at their existing owner.

The following fields describe the legacy archive shape and remain applicable
when maintaining its records:

Every record identifies what produced it, when, and in which commits:

- `Archive ID`: a stable `PXL-ARCHIVE-NNN`, assigned in order and never reused.
- `Type`: `decision`, `promotion`, `completion`, `fix`, `finding`, `proposal`,
  `dependency`, `roadmap`, or `import`.
- `Origin`: the identity of what produced the event, such as `PXL-TODO-001`,
  `PXL-PROPOSAL-002`, `MATH-FINDING-001`, or `owner decision`.
- `Author`: who wrote the record: `owner`, `claude`, or `codex`. It names the
  writer of the record, not of the commits, which carry the owner's identity.
- `Reference date`: when the event happened.
- `Commits`: the full hashes of the commits that carried the event. A record
  added in the same documentation-only commit as its event cannot name that
  commit; it says `with this record (parent <full hash>)`, and
  `git log -S <Archive ID>` finds it.
- `Reference commit`, optional: the baseline a record describes, when it
  differs from `Commits`.
- `Original path`, for a moved or imported record; imported records from
  another repository name it in this field.

A legacy archive record about one module carries that module's key in `Boundary`.
Do not duplicate that record in a module history. New HISTORY entries in adopted
scopes own new events and link existing historical owners when relevant.

[`docs/archive/README.md`](../archive/README.md) is a router: one table row per
record, in `Archive ID` order, with the ID, date, type, origin, author, a
one-line summary, short commit hashes, and the link to the record. A row says
enough to decide whether a record is the one needed; the record holds the full
context. Find the event in the router, then read only its record.

- Records are `Lifecycle: historical` and `Mutation: snapshot`. The body and
  baseline are preserved; only narrowly identified metadata or link
  corrections and appended reconciliation sections are allowed.
- A record is true only for its baseline. It never owns current technical
  facts, open work, or direction.
- An imported record keeps the language of its body. The documents written
  before this policy (PXL-ARCHIVE-001 to PXL-ARCHIVE-006) are in Portuguese,
  under an English header. The source cites the decision notes,
  PXL-ARCHIVE-001, by path (`docs/notas.md, 4.13`), by question number
  (`(5.2)`), and by the question number of the InteractiveEditor rework
  (`P8.5`).

## Portals

A portal is a pointer-only document kept at a path that something outside the
documentation cites. It has `Surface: portal`, `Authority role: portal`,
`Indexing: pointer-only`, and a `Canonical` path, and says nothing else of
substance. [`docs/notas.md`](../notas.md) is the one portal: source comments
cite the path of the pre-policy notes, now PXL-ARCHIVE-001.

## Module surfaces

A module is one boundary under `docs/modules/<boundary>/`: `primitives`,
`math`, `events`, or `generator`. A module is a concept, and it covers both
languages where both have it; its `REFERENCE.md` describes both sides. A module
is created when its boundary is decided.

Required from creation:

- `MANIFEST.md` routes identity, build and project files, languages, target
  frameworks, dependencies, public API surface, documentation surfaces,
  evidence locations, and related boundaries. It does not reproduce public
  symbols.
- `README.md` is a concise introduction.
- `REFERENCE.md` is the single normative current technical contract.

Created on demand, together with their first record: `ISSUES.md`,
`FINDINGS.md`, `VALIDATION_REQUIREMENTS.md`, `VALIDATIONS.md`, `HISTORY.md`, `CHANGELOG.md`,
`INTERNALS.md`, `audits/`, and `migrations/`. The absence of an on-demand
surface means no record has been written; it is not evidence that no defect,
finding, or requirement exists.

`Related boundaries` aids traversal only. It does not create or imply a build
or package dependency.

## Tests and continuous integration

The tests under `cpp/tests/` and `dotnet/PixieLib.Tests/`, and the CI runs on
GitHub, are evidence: they demonstrate claims and never define behavior. A
check that compares bits across the two languages proves parity only for the
inputs and the compilers it ran with. A test console written outside the
repository, for a comparison or a deliberately broken copy, is evidence only
when its result is recorded with its inputs; otherwise it is a working aid.

## Commits

- Messages are in English and start with a prefix in parentheses: `(feat)`,
  `(fix)`, `(refactor)`, or `(docs)`. The subject is short; the body says what
  changed and why.
- Code and documentation go in separate commits. The documentation commit that
  records code work cites the hashes of the code commits.
- Commits carry the owner's identity only, as author and committer:
  `Rafael Sakamoto <rafael.sakamoto1@hotmail.com>`, with no co-author or tool
  attribution lines.
- Work goes to `main`. A session that can push only to a branch of its own
  pushes there, fast-forwards `main` to the same commit, and deletes its
  branch; no other branch is created without an owner decision.
- After a push, CI on GitHub is checked: a red `main` comes before anything
  else, and what only MSVC or the .NET Framework shows appears only there.
- History may be rewritten only before it is pushed; afterwards, a correction
  is a new commit.

## Releases

A new version starts by raising the root `version.json`, in the commit that
makes the change that needs it. `dotnet/PixieLib/PixieLib.csproj` derives the
package `Version` from that source, as the authority table and development
guide specify. Below 1.0, an API break raises the minor version. The
owner publishes through `.github/workflows/publish.yml`, which runs CI, packs,
publishes to nuget.org, and creates the tag; sessions never create tags. The
C++ side is released by the same tag.

## Metadata

Indexable documents carry the bold-label metadata defined by the schema, one
value per physical line, near the top of the file. `Kind`, `Lifecycle`,
`Surface`, `Boundary`, `Authority role`, `Mutation`, and `Indexing` are
independent dimensions. Paths in metadata are repository-relative with forward
slashes.

- `current` is maintained with the repository.
- `frozen` stays live but cannot expand without its recorded unfreeze condition.
- `historical` is a dated snapshot and never current-state authority.
- An empty registry states its baseline explicitly.

Document IDs and record IDs are stable and never renumbered or reused.

## Language and authoring

Versioned and `.local/` documentation is written in English, except the body of
an imported record. Code and code comments are in English. Documents must be
understandable without a private prompt, a conversation, an external
workspace, or knowledge of which person or tool wrote them. Unadopted external
procedures, including agent tooling, may add emphasis but do not own a format,
path, authority rule, or acceptance criterion here. Adopted parent governance
and explicitly consumed peer contracts retain only their scoped authority.

## Conflict handling

- If source and a current normative reference disagree, record the exact
  conflict and stop for disposition; do not silently rewrite either side.
- Evidence demonstrates claims but does not define behavior.
- A finding becomes an issue only after verification.
- Historical bodies are not rewritten to match later truth; later outcomes are
  recorded separately.

## Enforcement

The generic PowerShell documentation checker accepts this repository through
`-RepositoryPath` and a configuration selecting its metadata schema. Use the
supplied project entry point when present. `-AdditionalPath` includes new documents
without scanning unrelated ignored state. Scoped checks declare parent and peer
roots explicitly; missing optional scopes are reported as unavailable and not
validated. Full workspace qualification requires all participating scopes.

The checker validates declared structure, links/anchors, identifiers, metadata
and work references. It does not establish native/managed runtime, numeric
parity, package or consumer acceptance. Documentation-only changes use
structural review and history-preservation checks; they do not require
reopening product tests. Standalone source builds remain independent of VAW.
Reports name the checker scope and distinguish structural verification from
manual semantic review.
