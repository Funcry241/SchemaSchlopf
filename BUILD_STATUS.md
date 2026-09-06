# Build status

Revision source: SchemaSchlopf 0.1.0 r024 `GitPublicationBytePreservationClosure`

Bound base: sealed r023 `GitPublicationRootPathBootstrap`. The user-supplied assistant export was
independently byte-checked on 2026-09-06 with 81/81 export-manifest entries and 79/79 managed source
entries matching. The r023 `SOURCE_MANIFEST.sha256` file SHA-256 is
`7ec5b080001f315d11057a8998fea7b30e85f3984736f4f60c19a8c63abd064a`; the supplied assistant
export ZIP SHA-256 is `f9d7d074e2f92e65a5f46dfe9d37632f6cf922bb397be950839e4b6b160f75c3`.

This file records construction expectations only. GreenBase promotion is determined by the
installed Take mechanism and its observed gates; this document is not release authority.

Expected Rust test counts remain unchanged from r023:

```text
TEST-CORE           120 tests
TEST-ALL-FEATURES   135 tests
```

## Purpose

r024 closes the demonstrated Git publication byte-transport defect without changing Rust code or
validator authority. Root `.gitattributes` disables Git text/EOL normalization repository-wide with
`* -text`; root `LICENSE` is byte-identical to `docs/LICENSE-MIT.txt`.

A disposable Git 2.47.3 publication round-trip of the exact r024 target produced zero managed-source
hash mismatches for fresh checkouts forced through `core.autocrlf=false`, `input`, and `true`.

Normal successful Take completion must run the unchanged installed gates and regenerate:

```text
./assistant_export_latest.zip
```

Production validator semantics, dependencies, normative schema bytes, profile hashes, XSD semantics
and persisted-byte instance validation remain unchanged.
