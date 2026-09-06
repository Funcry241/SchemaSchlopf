# SchemaSchlopf · Start here

SchemaSchlopf is a deliberately narrow, read-only XSD 1.0 validator for exact hash-bound MusicXML
score-schema profiles.

## Read order

Before architecture or code decisions, read:

1. `VERSION`
2. `docs/assistant_memory/020_architecture_essence_v0.md`
3. `docs/assistant_memory/architecture_essence_bootstrap_v0.json`
4. `docs/governance/codex_v0.md`
5. `docs/contracts/schema_profile_qualification.md`
6. `docs/contracts/musicxml40_profile_closure_v0.md`
7. `docs/contracts/open_source_publication_readiness_v0.md`
8. `docs/contracts/git_publication_root_path_bootstrap_v0.md`
9. `docs/contracts/git_publication_byte_preservation_v0.md`
10. `docs/contracts/console_contract_v1.md`
11. `docs/contracts/take_contract_v0.md`
12. `docs/contracts/assistant_export_contract_v0.md`
13. `docs/contracts/simple_type_foundation_v0.md`
14. `docs/contracts/complex_type_foundation_v0.md`
15. `docs/contracts/instance_validation_foundation_v0.md`
16. `docs/contracts/instance_validation_closure_v0.md`
17. the newest installed proof under `docs/proofs/`

Repository state and bound normative source bytes outrank chat history and assistant memory.

## Current technical authority

```text
Validator closure established at: 0.1.0-r021 · MusicXml40ProfileClosure
MusicXML 3.1:                     COMPLETE / exact bound score profile
MusicXML 4.0:                     COMPLETE / exact bound score profile
Persisted-byte validation:        QUALIFIED for either exact profile
```

r020 was genuinely complete for the explicitly supported 3.1 profile. r021 exists only because the
supported profile was explicitly changed to include MusicXML 4.0; it did not reveal a retroactive
gap in r020.

r022 `OpenSourcePublicationReadinessPortableTestRootClosure` completed the intended public
repository surface and test-root portability. A subsequent Git round-trip exposed a separate
byte-transport defect. r023 `GitPublicationRootPathBootstrap` provided only the mandatory fail-closed
path-admission bridge. r024 `GitPublicationBytePreservationClosure` installs root `.gitattributes`
and `LICENSE` and proves zero managed-source hash mismatches in fresh Git checkouts with
`core.autocrlf=false`, `input`, and `true`. r024 inherits r021 validator authority unchanged and may
not widen XSD semantics, MusicXML profiles, repair, writer or network authority.

The exact 4.0 authority is limited to the three score XSD bytes under
`docs/normative_sources/musicxml/4.0/schema/`. Exact hashes select the profile; a version label,
instance `version` attribute, schema hint, network resource or structurally similar XSD does not.

The productive revision command remains exactly:

```text
run.cmd --take
```
