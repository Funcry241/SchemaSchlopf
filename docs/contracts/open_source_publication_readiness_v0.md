# Open-source publication readiness contract v0

## Purpose

r022 `OpenSourcePublicationReadinessPortableTestRootClosure` prepares the already-complete SchemaSchlopf validator
for public source distribution without widening validation authority.

The technical validator boundary was completed by r021 `MusicXml40ProfileClosure`: exact
MusicXML 3.1 and 4.0 score-schema profiles share the qualified persisted-byte XSD 1.0 runtime.

## Allowed r022 change surface

r022 may change publication/repository surfaces and the narrowly demonstrated test-root portability surface:

```text
Cargo package metadata
public README text
license / third-party notices
security / contribution documentation
advisory assistant-memory state
historical construction / proof metadata
VERSION and source seal
test-only fixture path anchoring required to remove compile-time absolute repository roots
```

`Cargo.lock` may be bound byte-identically because Take Contract v0 requires both Cargo surfaces
whenever `Cargo.toml` is touched.

## Forbidden r022 change surface

r022 must not change:

```text
production validator semantics
runtime schema path/profile-selection behavior
Cargo.lock dependency graph or dependency versions
MusicXML 3.1 or 4.0 normative schema bytes
bound profile hashes
XSD semantic support
instance-validation behavior
repair or writer authority
network/resource resolution authority
public validator API semantics
```

## Test-root portability closure

A copied project tree may carry a Cargo `target/` directory containing an already-built unit-test
binary. The r021 unit tests embedded `env!("CARGO_MANIFEST_DIR")`, so such a binary retained the
absolute path of the directory in which it had originally been compiled. Cargo may reuse that
binary when source/build fingerprints are otherwise unchanged.

r022 therefore replaces compile-time absolute package-root construction inside unit-test fixture
paths with package-root-relative paths. Cargo's documented `cargo test` execution contract sets the
working directory of unit and integration tests to the package root. This change is test-only and
creates no runtime schema-location, XSD, MusicXML or validation authority.

The source change also intentionally forces the first post-install core test gate to rebuild the
lib-test binary, so the already-running r021 Take bootstrap can safely verify r022 even when the
project directory was copied together with `target/`.

## Public claim

The intended public claim is deliberately narrow:

> SchemaSchlopf is a fail-closed Rust XSD 1.0 validator for explicitly bound MusicXML score-schema
> profiles.

It must not be marketed as a general-purpose XSD 1.0 validator or a drop-in replacement for
libxml2, .NET XML Schema or other general engines.

## Third-party source boundary

The repository may distribute the exact bound MusicXML/W3C schema bytes only with their upstream
notices preserved. `docs/THIRD_PARTY_NOTICES.md` documents provenance; it does not relicense those
files under SchemaSchlopf's MIT license.

## Security claim boundary

Offline/fail-closed architecture does not imply unlimited resistance to resource exhaustion.
`docs/SECURITY.md` must state that callers handling hostile or arbitrarily large XML should impose
appropriate resource limits around the validator unless and until an explicit in-library resource
budget becomes supported product scope.

## Completion rule

If the normal installed Take gates pass, the source seal verifies and the assistant export is
regenerated, r022 closes publication readiness for the current repository scope. No r023 follows
from this contract merely to add a CLI, generic XSD support, another MusicXML profile, embedded
schemas, API redesign or cosmetic refactoring.
