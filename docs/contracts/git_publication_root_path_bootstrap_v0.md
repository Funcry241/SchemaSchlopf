# Git publication root-path bootstrap contract v0

## Purpose

r023 `GitPublicationRootPathBootstrap` is a one-revision governance bridge required by the
fail-closed r022 Take mechanism.

The intended Git publication closure requires two new repository-root files:

```text
.gitattributes
LICENSE
```

The already-running r022 bootstrap rejects both paths as outside its allowed project tree before
installation. Therefore they cannot be introduced in the same Take that teaches the next bootstrap
to manage them.

## Demonstrated trigger

A local Git round-trip of the exact sealed r022 source tree demonstrated configuration-dependent
byte drift:

```text
core.autocrlf=false -> 4 / 77 managed files mismatched the r022 source seal
core.autocrlf=true  -> 70 / 77 managed files mismatched the r022 source seal
```

The defect is publication transport, not validator semantics.

## r023 allowed change surface

r023 may only:

```text
admit .gitattributes and LICENSE as controlled repository-root Take paths
include those paths in managed-source enumeration when they exist
add focused governance assertions that the two paths are permitted
update VERSION / repository status / bootstrap documentation / advisory memory / source seal
```

r023 must not create `.gitattributes` or `LICENSE`. Their absence in r023 is intentional and bounded
to this bootstrap revision.

## r023 forbidden change surface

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

## Why two Takes are mandatory

The Take that is currently executing determines whether payload paths are legal. Code contained in
that payload cannot retroactively change the pre-install path gate of the already-running bootstrap.
Accordingly:

```text
r022 bootstrap installs r023 path-admission capability
r023 bootstrap installs r024 .gitattributes / LICENSE / byte-preservation closure
```

This is a bootstrap boundary, not an exception to fail-closed governance.

## Completion rule

r023 is complete when the normal installed Take gates pass, its source seal verifies, and its
assistant export is regenerated. It creates no Git byte-preservation claim by itself; that claim is
reserved for r024 after the new root files are actually installed and fresh-clone proof succeeds.
