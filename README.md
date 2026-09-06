# SchemaSchlopf

SchemaSchlopf is a deliberately narrow, read-only XSD 1.0 validator written in Rust for exact
hash-bound MusicXML score-schema profiles.

It currently supports the bound **MusicXML 3.1** and **MusicXML 4.0** score XSD bundles. The
validator operates on the actual persisted XML bytes, performs no repair or mutation, uses no
network schema resolution, and fails closed when a schema bundle or required semantic surface is
outside the qualified profile.

## Scope

SchemaSchlopf deliberately does **not** claim to be a general-purpose XSD 1.0 validator. Its claim
is narrower and auditable: the XSD 1.0 semantics required by explicitly bound MusicXML score-schema
profiles are qualified completely for those exact schema bytes.

Qualified profiles:

```text
MusicXML 3.1 score XSDs          QUALIFIED
MusicXML 4.0 score XSDs          QUALIFIED
Persisted-byte instance validator QUALIFIED for either exact bound profile
```

The 4.0 scope is the score schema (`musicxml.xsd` plus the bound `xml.xsd` and `xlink.xsd` imports).
`container.xsd`, `opus.xsd`, `sounds.xsd`, DTD validation, arbitrary XSD 1.0 and XSD 1.1 are outside
the current claim.

Profile selection is based on the exact schema bytes. Version strings, schema-location hints,
network resources and merely similar schemas do not create authority. Unknown or mixed bundles
fail closed.

## Library usage

SchemaSchlopf does not silently download schemas. The caller supplies a directory containing one of
the exact supported schema bundles and validates the bytes that are actually intended to be the
proof subject:

```rust,no_run
use schemaschlopf::compile_bound_instance_validator;

fn validate_score(
    schema_dir: &std::path::Path,
    score_path: &std::path::Path,
) -> Result<(), Box<dyn std::error::Error>> {
    let validator = compile_bound_instance_validator(schema_dir)?;
    let bytes = std::fs::read(score_path)?;
    let report = validator.validate_bytes(&bytes)?;

    println!("validated root: {}", report.root_local_name());
    Ok(())
}
```

The exact supported schema files and their SHA-256 bindings are documented in:

```text
docs/normative_sources/musicxml/3.1/schema_profile_manifest.md
docs/normative_sources/musicxml/4.0/schema_profile_manifest.md
```

## Security and correctness boundary

SchemaSchlopf is offline and has no external schema or DTD resolver. Unsupported DTD/entity
surfaces fail closed, and schema hints never replace the bound schemas. It is a validator, not a
repair layer.

SchemaSchlopf is not a resource sandbox for arbitrarily large hostile XML inputs. Callers handling
untrusted data should apply appropriate input-size, memory and execution-time limits around the
validator. See `docs/SECURITY.md` for the documented boundary.

## Command-line tooling

The repository binary is primarily a schema-profile qualification/development tool. It is **not**
presented as a general end-user MusicXML validation CLI. Public consumers should use the library
API unless and until a separate CLI scope is explicitly defined.

Repository development commands on Windows:

```text
run.cmd
run.cmd --details
run.cmd --take
```

## Licensing

SchemaSchlopf code is licensed under the MIT License. The conventional repository license is
`LICENSE`; `docs/LICENSE-MIT.txt` retains the same byte-identical license text for the documented source boundary.

The bound MusicXML/W3C schema files retain their own upstream copyright and licensing notices and
are not relicensed as SchemaSchlopf code. See `docs/THIRD_PARTY_NOTICES.md`.

## Contributing

Please read `docs/CONTRIBUTING.md`. The central architectural rule is that unsupported behavior
fails closed and that new validation authority requires explicit qualification rather than silent
scope expansion.

## Current repository revision

```text
0.1.0-r024 · GitPublicationBytePreservationClosure
validator authority inherited unchanged from r021 · MusicXml40ProfileClosure
```

r024 closes the demonstrated Git publication transport defect. Root `.gitattributes` disables Git
text/EOL normalization repository-wide (`* -text`), so fresh clones preserve the byte-bound managed
source seal under the tested `core.autocrlf` configurations. Root `LICENSE` exposes the existing MIT
license conventionally. Production validator semantics are unchanged.

## Byte-preserving Git checkout

SchemaSchlopf deliberately seals exact managed-source bytes. The repository therefore disables Git
text normalization for every tracked path. A fresh-clone qualification for r024 produced zero
managed-source hash mismatches with `core.autocrlf=false`, `input`, and `true`; see
`docs/proofs/r024_git_publication_byte_preservation_20260906.md`.
