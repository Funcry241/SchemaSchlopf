# Contributing to SchemaSchlopf

SchemaSchlopf intentionally optimizes for a small, auditable claim rather than feature breadth.
Contributions are welcome when they preserve that property.

## Core rules

1. Repository bytes and bound normative sources outrank assumptions or chat history.
2. SchemaSchlopf validates; it does not repair or rewrite MusicXML.
3. Supported schema profiles are exact-byte-bound. Similarity, filenames and version strings do not
   create authority.
4. Unsupported semantics fail closed.
5. No network, platform-specific XSD engine or hidden fallback may become productive authority.
6. A differential oracle may expose disagreements but does not become normative truth.
7. New validation authority requires explicit qualification and regression evidence.
8. Publication/refactoring work must not silently widen the XSD or MusicXML claim.

## Before proposing a change

Classify the change first:

- **Defect within the supported claim:** demonstrate the failing case and why the existing claim
  requires a fix.
- **Explicit profile/scope change:** state the new authority boundary and qualification work.
- **Documentation/publication/tooling:** keep validation semantics unchanged unless a defect is
  independently demonstrated.
- **Nice-to-have expansion:** do not assume it belongs in SchemaSchlopf merely because it is
  possible.

## Local checks

The repository's installed Take process uses these Rust gates:

```text
cargo test --locked
cargo test --locked --all-features
cargo clippy --locked --all-targets --all-features -- -D warnings
cargo run --locked --release --bin schemaschlopf
```

Run `cargo fmt --check` as an additional source-format check when Rust source changes.

On the managed Windows project tree, the productive revision workflow is:

```text
run.cmd --take
```

The Take mechanism is repository governance, not XSD authority.

## Normative files

Do not modify files under `docs/normative_sources/` as formatting or cleanup. Their exact bytes are
part of the bound profile identity. Any legitimate normative-source change is a scope change and
requires explicit qualification.
