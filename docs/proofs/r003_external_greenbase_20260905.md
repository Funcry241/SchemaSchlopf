# r003 external GreenBase proof · 2026-09-05

The user executed the actual `0.1.0-r003 · TakeMechanismFoundation` candidate on Windows.

Observed evidence:

```text
cargo test                                      11 passed / 0 failed
cargo test --all-features                       21 passed / 0 failed
cargo clippy --all-targets --all-features -- -D warnings   success
cargo run --release                             success
run.cmd --seal                                  success
SOURCE_MANIFEST SHA-256                         4fade4682b1ac7ff956a1e120305e8911224ebc8406e9826402928cc319b16da
run.cmd                                         success
Schema bundle                                   QUALIFIED
Instance validation                             NOT QUALIFIED
```

This promotes r003 to GreenBase for its exact claim boundary. It does not create MusicXML instance-validation authority.
