# SchemaSchlopf Take Contract v0

A Take is a byte-bound, fail-closed source delta installed only from a sealed GreenBase. The Take mechanism is governance infrastructure; it creates no XSD or MusicXML authority.

## One-command rule

The normal productive user command is exactly:

```text
run.cmd --take
```

No Take path is supplied. The bootstrap searches the project root and the user's Downloads directory for files whose names begin:

```text
SchemaSchlopf_Take_
```

Exactly one non-rejected package applicable to the current `VERSION` may exist. Zero applicable packages or multiple applicable packages fail closed.

## Package format

The ZIP contains exactly:

```text
SCHEMASCHLOPF_TAKE.txt
payload/<every declared target file>
```

The strict manifest binds:

```text
format=SchemaSchlopfTake/1
project=SchemaSchlopf
base_version=<version>
base_revision=<revision>
target_version=<version>
target_revision=<exact-next-revision>
name=<take-name>
allow_dependency_change=<true|false>
allow_normative_change=<true|false>
file=<path>|<target-sha256>|<base-sha256-or-ABSENT>
...
```

Every Take declares both `VERSION` and `SOURCE_MANIFEST.sha256`. Existing changed files bind exact base SHA-256 values; newly added files bind `ABSENT`. Deletion remains unsupported in Take Contract v0.

## Pre-Take gates

Before any project source byte changes, the bootstrap proves:

1. current managed source matches `SOURCE_MANIFEST.sha256` exactly;
2. ZIP paths are safe and canonical;
3. ZIP tree equals the manifest file set exactly;
4. target SHA-256 values match payload bytes;
5. manifest base identity equals current `VERSION`;
6. target revision is exactly the next numeric revision;
7. every changed file matches its bound base SHA-256 or expected absence;
8. only controlled project paths are touched;
9. dependency surfaces require `allow_dependency_change=true` and both `Cargo.toml` and `Cargo.lock`;
10. normative-source changes require `allow_normative_change=true`.

Unknown or ambiguous state fails closed.

## Installed gates

After installing verified payload bytes, SchemaSchlopf runs:

```text
TREE
cargo test --locked
cargo test --locked --all-features
cargo clippy --locked --all-targets --all-features -- -D warnings
cargo run --locked --release --bin schemaschlopf
ASSISTANT-EXPORT
```

`ASSISTANT-EXPORT` verifies the newly installed source seal and writes the stable root-level:

```text
assistant_export_latest.zip
```

Only after export succeeds is the target revision announced as installed.

## Rollback

Installation failure, source/Rust gate failure, or automatic assistant-export failure rejects the candidate. Every changed project file is restored to its exact previous state, the prior source seal is re-verified, and the restored GreenBase receives the Rust gates again. The rejected package SHA-256 is recorded below `.schemaschlopf/` so discovery cannot silently retry it.

The stable `assistant_export_latest.zip` is generated local state rather than source authority. Export replacement is designed to preserve the prior successful ZIP if installing a replacement fails.

## GreenBase source seal

`SOURCE_MANIFEST.sha256` binds the controlled project source tree including `Cargo.lock` but not itself. Local `target/`, `.git/`, `.schemaschlopf/`, Take packages, and exactly the stable generated `assistant_export_latest.zip` are excluded from source authority.

No other arbitrary root-level file is exempted.

## Scope boundary

The Take mechanism and assistant-export completion create no validation, repair, schema, or music authority. They control revision installation, proof gates, rollback, and evidence transport only.

## r004 → r005 bootstrap boundary

The r005 source is installed by the pre-existing r004 bootstrap process. Code introduced by r005 cannot retroactively add a post-success hook to that already-running r004 process. Therefore r005 establishes the one-command mechanism; the first Take executed **from r005** is the first end-to-end execution of automatic post-Take export. No later revision may use this bootstrap boundary as an exception to the one-command rule.


## r022 → r023 → r024 Git-publication bootstrap boundary

The r022 path gate did not admit repository-root `.gitattributes` or `LICENSE`. Because path legality
is checked before payload installation, a Take containing those new root files cannot also teach
the already-running r022 bootstrap to accept them.

r023 therefore admits those two names as controlled root paths and includes them in managed-source
enumeration when present, but intentionally does not create them. The first Take executed from r023
may then install the r024 Git byte-preservation closure. This one-revision bridge creates no
validator or Git byte-preservation authority by itself.

r024 installs both controlled root files. `.gitattributes` applies `* -text` repository-wide so Git
text/EOL normalization cannot rewrite the byte-bound managed source in ordinary clean checkouts;
root `LICENSE` mirrors `docs/LICENSE-MIT.txt`. The external fresh-clone proof is publication evidence,
while normal Take promotion authority remains the installed source/Rust/export gates.
