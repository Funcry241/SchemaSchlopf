# SchemaSchlopf Assistant Export Contract v0

The assistant export is a read-only convenience package for transferring a proven SchemaSchlopf GreenBase into a new assistant thread or analysis environment. It creates no validation authority.

## Normal production trigger

A successful productive Take automatically exports:

```text
run.cmd --take
```

No second export command is required.

For maintenance/re-export without a Take, this remains available:

```text
run.cmd --assistant-export
```

Both paths first require an exactly sealed GreenBase. Any source-tree drift rejects before export.

## Stable output boundary

Exactly one stable latest ZIP is written directly into the SchemaSchlopf project root:

```text
assistant_export_latest.zip
```

This filename is generated local evidence transport and is explicitly excluded from `SOURCE_MANIFEST.sha256`. No arbitrary root-level export names are exempted from the tree gate.

The handoff text is carried **inside** the ZIP; no separate root-level handoff file is required.
It may report the repository's already-established `instance_validation_qualified` state, while
`instance_validation_authority_created=no` remains true because exporting bytes creates no new
authority.

## ZIP contents

The ZIP contains exactly:

```text
assistant_handoff_latest.txt
EXPORT_MANIFEST.sha256
SchemaSchlopf/SOURCE_MANIFEST.sha256
SchemaSchlopf/<every file bound by SOURCE_MANIFEST.sha256>
```

It therefore includes `Cargo.lock`, source, contracts, proofs, tests, and the exact normative XSD bytes because those are part of the sealed source tree.

It excludes `.git/`, `.schemaschlopf/`, `target/`, Take ZIPs, caches, the root-level export file itself, and any unsealed local files.

## Export manifest and replacement

`EXPORT_MANIFEST.sha256` binds every ZIP entry except itself. SchemaSchlopf constructs the ZIP, reopens it, verifies the exact entry set and bytes, and only then replaces the stable latest export.

If a prior `assistant_export_latest.zip` exists, replacement preserves the previous bytes if installing the new ZIP fails. A broken export must not destroy the last successful assistant export.

## Take integration

For `run.cmd --take`, automatic export is part of Take completion:

1. target source is installed;
2. target source seal and all Rust gates pass;
3. assistant export is built and verified from that exact target GreenBase;
4. only then is the Take announced as installed.

If step 3 fails, the candidate is rejected and the prior GreenBase is restored. The prior successful export is preserved where possible.

## Authority

The assistant export may:

- read a sealed GreenBase;
- copy its exact bytes;
- bind copied bytes with hashes;
- provide a concise handoff pointer.

It may not:

- repair or mutate managed project source;
- change the source seal;
- create schema or MusicXML validation truth;
- include unsealed assistant-generated reports as repository authority.
