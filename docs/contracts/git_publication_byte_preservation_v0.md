# Git publication byte-preservation contract v0

## Purpose

r024 `GitPublicationBytePreservationClosure` closes the concrete Git transport defect demonstrated
against the sealed r022 source tree and made installable by the r023 root-path bootstrap.

SchemaSchlopf source authority is byte-bound by `SOURCE_MANIFEST.sha256`. A public Git checkout must
therefore preserve the managed working-tree bytes rather than silently rewriting line endings.

## Required repository files

The repository root contains:

```text
.gitattributes
LICENSE
```

`LICENSE` is byte-identical to `docs/LICENSE-MIT.txt` and makes the SchemaSchlopf code license
visible at the conventional repository location. It does not relicense the bound MusicXML/W3C
schema files; `docs/THIRD_PARTY_NOTICES.md` remains authoritative for that third-party boundary.

`.gitattributes` establishes the repository-wide rule:

```text
* -text
```

The rule is intentionally repository-wide. The r022 defect proof showed that protecting only the
four CRLF-bound normative XSD files would be insufficient: with `core.autocrlf=true`, 70 of 77
managed files drifted from the source seal.

## Byte-preservation claim

For tracked files governed by the repository attributes, Git text/EOL normalization must not
change working-tree bytes. Publication qualification requires a fresh-clone round trip from the
exact r024 target tree and a complete comparison against `SOURCE_MANIFEST.sha256` under at least:

```text
core.autocrlf=false
core.autocrlf=input
core.autocrlf=true
```

Each configuration must produce zero managed-source hash mismatches.

This claim is limited to Git text/EOL normalization and the tested clean checkout path. It does not
claim protection against a user deliberately editing files, custom higher-precedence attributes,
external filters, filesystem corruption, or other transformations outside the repository contract.

## Allowed r024 change surface

r024 may only:

```text
add repository-root .gitattributes
add repository-root LICENSE as an exact copy of docs/LICENSE-MIT.txt
add the Git publication closure contract and fresh-clone proof
update publication/repository documentation, advisory memory, VERSION and source seal
```

## Forbidden r024 change surface

```text
production validator semantics
Cargo.toml or Cargo.lock
dependency graph
MusicXML 3.1 or 4.0 normative schema bytes
profile hashes or profile selection
XSD semantic support
persisted-byte validation behavior
repair, writer, network, CLI or generic-XSD authority
```

## Completion rule

r024 is complete only when:

1. the exact r024 target tree passes the fresh-clone comparison with zero mismatches for the tested
   `core.autocrlf` configurations;
2. the normal installed Take gates pass;
3. the r024 source seal verifies; and
4. `assistant_export_latest.zip` is regenerated from the installed GreenBase.

The publication closure changes repository transport/distribution only. Validator authority remains
that established by r021 `MusicXml40ProfileClosure`.
