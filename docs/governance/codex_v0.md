# SchemaSchlopf Codex v0

The Codex governs how SchemaSchlopf may change. It does not define XSD semantics;
those come from W3C XML Schema 1.0 and the exact bytes of each explicitly bound MusicXML schema profile.

## K00 – GreenBase before change

Every productive revision starts from the latest repository state with fresh, explicit
proof for its current claim boundary. A failed or unverified candidate is never a base.

## K01 – Claim boundary first

Every revision must state what it is allowed to prove before code changes begin.
A revision may not silently widen `InstanceValidationQualified`, schema-profile scope,
or write authority.

## K02 – Minimal declared change surface

A revision changes only files needed for its named purpose. Unrelated cleanup,
dependency refreshes, formatting churn, and opportunistic refactors are separate work.

## K03 – Dependency changes are architectural changes

`Cargo.toml` and `Cargo.lock` are controlled surfaces. Dependency additions, removals,
version changes, feature changes, or lockfile drift require explicit declaration and review.

## K04 – Normative bytes are immutable by default

Files below `docs/normative_sources/` are bound evidence. A revision may not modify or add them
unless its explicit purpose is a schema-profile qualification. Changing bytes of an existing bound
profile invalidates that profile until requalified; adding a separately bound profile does not
silently weaken or replace already-qualified profile authority.

## K05 – Cheap fail-closed gates first

Before expensive tests, check package/tree integrity, declared change scope, forbidden
paths, version/revision identity, and normative-source integrity. Unknown input means reject.

## K06 – Tests prove only named behavior

A passing test suite is evidence for the behaviors it actually exercises. Test counts are
not semantic authority and must never be used to imply unimplemented XSD behavior.

## K07 – Strict compiler hygiene

A candidate is not GreenBase with compiler warnings or Clippy warnings. The minimum local
Rust gate is:

```text
cargo test
cargo test --all-features
cargo clippy --all-targets --all-features -- -D warnings
cargo run --release
```

## K08 – Console transports proof; it does not manufacture it

Console output must distinguish qualified, not-qualified, rejected, and unsupported states.
It must never label MusicXML instance validation as qualified before that authority exists.
Build/test evidence is not printed as runtime truth unless the running binary can bind it to
an actual proof artifact.

## K09 – Fail-closed regression for every boundary bug

Any bug that weakens a qualification boundary receives a focused regression test before the
fix can become GreenBase. The r001 implicit `xml:` prefix defect is the first example.

## K10 – No repair path

No validation or qualification failure creates permission to rewrite XSD or MusicXML.
SchemaSchlopf remains read-only.

## K11 – No platform or network authority

XSD meaning may not depend on Windows, PowerShell, .NET, MSXML, libxml2 runtime behavior,
or network availability.

## K12 – Oracle disagreement blocks release

Differential oracles can expose discrepancies but cannot decide normative truth. An
unresolved disagreement blocks qualification/release of the affected claim.

## K13 – Final diff is authoritative for the revision

Before accepting a revision, inspect the actual final changed file set and dependency lock.
The plan does not override the final tree.

## K14 – GreenBase promotion is explicit

A source candidate becomes GreenBase only after all required gates are observed on the
actual candidate bytes. Failed candidates remain rejected history; they are not silently
repaired in place and called green.

## K15 – Take packages are byte-bound deltas

A Take may install only files explicitly declared in its manifest and must bind both target bytes
and the exact expected base state. A filename, revision label, or assistant statement is not
sufficient provenance.

## K16 – Rollback is part of rejection

A post-install gate failure is not merely a failed test. The Take must restore the exact previous
bytes and re-prove the restored GreenBase. The rejected package must not be silently retried by
auto-discovery.


## K17 – Sealed tree before Take

A productive Take may begin only from a repository tree whose managed bytes match the current
`SOURCE_MANIFEST.sha256` exactly. Unknown top-level source paths or lockfile drift reject before
mutation. Dependency-changing GreenBases are sealed only after their final `Cargo.lock` exists.


## K18 – Assistant export is read-only evidence transport

An assistant export may copy only an already sealed GreenBase and must write outside the managed source tree. It may carry repository bytes and handoff metadata, but it creates no new schema, instance-validation, repair, or release authority. Unsealed local state is excluded.


## K19 – Productive Take workflow is one command

The normal user-facing revision operation is exactly `run.cmd --take`. The Take path is not a
normal user input: auto-discovery must resolve exactly one applicable non-rejected package or fail
closed. After all target gates pass, the same command regenerates `assistant_export_latest.zip`
from the installed sealed GreenBase. Export failure rejects the candidate and restores the prior
GreenBase.

## K20 – Built-in datatype semantics are explicit and fail-closed

A bound XSD built-in receives value semantics only when its lexical space, white-space behavior,
value constraints, and representation are explicitly implemented and tested. Known-but-unimplemented
profile built-ins fail closed; they never fall back to string parsing. Numeric semantics may not be
silently narrowed to machine integer or floating-point ranges.


## K21 – Multiple profiles stay exact and disjoint

Supporting more than one MusicXML profile does not permit heuristic schema detection. The selected
profile must be identified by exact bound bytes and fully requalified. Mixed-version schema bundles,
unknown releases, instance version strings, and schema hints do not create profile authority.
