# r001 external GreenBase evidence – 2026-09-05

Authority class: recorded external execution evidence supplied by the user.

Candidate:

```text
SchemaSchlopf 0.1.0-r001
SchemaProfileQualificationFoundation
XML-prefix correction applied
```

Observed on Windows in repository copy `20260905_02`:

```text
cargo test
  8 passed
  0 failed

cargo clippy --all-targets --all-features -- -D warnings
  exit success
  no warnings reported

cargo run --release
  exit success
  SchemaBundleQualified = yes
  InstanceValidationQualified = no
  XsdElementKinds = 23
  XsdElementNodes = 3807
  XsdAttributeKinds = 19
  XsdAttributes = 3558
  GlobalSymbols = 413
  QNameReferences = 1371
  Imports = 2
```

The run also reported all three expected byte lengths and SHA-256 values exactly.

This evidence promotes the corrected r001 source state to the first SchemaSchlopf GreenBase
for the Phase-1 schema-profile qualification claim only. It does not qualify MusicXML
instance validation.
