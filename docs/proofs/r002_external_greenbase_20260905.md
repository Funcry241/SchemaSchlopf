# r002 external GreenBase proof · 2026-09-05

Candidate:

```text
SchemaSchlopf 0.1.0-r002
SchemaSchlopfCodexConsoleFoundation
```

Executed by the user on Windows from the materialized r002 tree:

```text
cargo test
11 passed / 0 failed

cargo clippy --all-targets --all-features -- -D warnings
success, no warnings

cargo run --release
success
```

Observed runtime claim boundary:

```text
Schema bundle          QUALIFIED
Instance validation    NOT QUALIFIED
RESULT                  SCHEMA PROFILE QUALIFIED
```

Observed inventory remained:

```text
XSD element kinds      23
XSD element nodes      3807
XSD attribute kinds    19
XSD attributes         3558
Global symbols         413
QName references       1371/1371 resolved
Imports                2/2 local
```

Therefore r002 is the GreenBase for r003.
