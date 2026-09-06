# r024 Git publication byte-preservation proof · 2026-09-06

This proof binds the exact r024 target constructed from the user-supplied sealed r023 assistant
export. It addresses only Git checkout byte preservation; it creates no validator authority.

## Bound base

```text
SchemaSchlopf 0.1.0-r023 GitPublicationRootPathBootstrap
r023 assistant export SHA-256:
  f9d7d074e2f92e65a5f46dfe9d37632f6cf922bb397be950839e4b6b160f75c3
r023 SOURCE_MANIFEST.sha256 file SHA-256:
  7ec5b080001f315d11057a8998fea7b30e85f3984736f4f60c19a8c63abd064a
r023 export entries verified: 81/81
r023 managed source entries verified: 79/79
```

## Repository rule under proof

```text
* -text
```

Root `LICENSE` is byte-identical to `docs/LICENSE-MIT.txt`.

## Fresh-clone method

The complete r024 target tree is committed to a disposable local Git repository with Git 2.47.3.
Three independent fresh clones are then forced through checkout with:

```text
core.autocrlf=false
core.autocrlf=input
core.autocrlf=true
```

Every managed path declared by the r024 `SOURCE_MANIFEST.sha256` is hashed in each clone and
compared to the sealed target value.

## Result

```text
core.autocrlf=false -> 0 managed-source mismatches
core.autocrlf=input -> 0 managed-source mismatches
core.autocrlf=true  -> 0 managed-source mismatches
```

The Git text/EOL transport defect demonstrated at r022 is therefore closed for the r024 repository
rule and tested checkout configurations. Production validator source, Cargo dependency surfaces and
all MusicXML 3.1/4.0 normative schema bytes remain unchanged from r023.
