# r004 external GreenBase proof · 2026-09-05

## Identity

```text
SchemaSchlopf 0.1.0 · r004
AssistantExportFoundation
base: 0.1.0-r003 · TakeMechanismFoundation
```

## User-executed Take proof

The r004 Take was constructed from the sealed r003 GreenBase and installed by the r003 Take mechanism.
The user supplied the complete console output for the following gates:

```text
PRE-TAKE-GATE                         OK
cargo test --locked                   11 passed / 0 failed
cargo test --locked --all-features    24 passed / 0 failed
cargo clippy --locked --all-targets --all-features -- -D warnings
                                      success
cargo run --locked --release --bin schemaschlopf
                                      success
Take installation                     success
```

The release run preserved the exact claim boundary:

```text
Schema bundle          QUALIFIED
Instance validation    NOT QUALIFIED
RESULT                  SCHEMA PROFILE QUALIFIED
```

## Installed GreenBase seal

```text
SOURCE_MANIFEST SHA-256
6a9ca571d05e237cb7e57be129019b0642255e65fb82483f3dc84a4d8d101f6e
```

The installed source tree contains 37 sealed source files.

## Assistant export proof

After installation the user executed:

```text
run.cmd --assistant-export
```

Observed result:

```text
GreenBase seal verified
sealed source files: 37
SOURCE_MANIFEST SHA-256:
6a9ca571d05e237cb7e57be129019b0642255e65fb82483f3dc84a4d8d101f6e
assistant_export_latest.zip SHA-256:
1df565e63fa24dddf13227c07d16f570cbb45a4dc265d9dcd9705926d9d8cb39
```

This export result is evidence transport only. It creates no XSD instance-validation authority.

## GreenBase decision

`0.1.0-r004 · AssistantExportFoundation` is accepted as GreenBase for subsequent Takes.
