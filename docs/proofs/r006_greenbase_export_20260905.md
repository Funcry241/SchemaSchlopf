# r006 GreenBase export proof — 2026-09-05

Accepted predecessor:

```text
SchemaSchlopf 0.1.0 r006
SimpleTypeValidationFoundation
```

The first r006 candidate was rejected by the installed Take mechanism because Clippy rejected
a runtime assertion on compile-time constants. The Take mechanism rolled the tree back to r005.

A second r006 candidate (`SimpleTypeValidationFoundationClippyRecovery`) moved that boundary to
a compile-time invariant and was subsequently accepted. The uploaded root assistant export
identifies the resulting sealed GreenBase as:

```text
version=0.1.0
revision=r006
name=SimpleTypeValidationFoundation
source_tree_seal_verified=yes
sealed_source_files=41
```

Authoritative r006 `SOURCE_MANIFEST.sha256` file SHA-256:

```text
499e538ad927fa9ed3845da66bae4737509d1f1f55795d725fe2fa90132eba61
```

The uploaded assistant export SHA-256 is:

```text
04d6ff9efe0a62f9b892c92930eee88a0419254abf6abd74b2900bdb69493119
```

The export is read-only evidence transport. It creates no new schema or instance-validation
authority.

r006 claim boundary remains:

```text
SchemaBundleQualified       = yes
SimpleTypeProfileQualified  = no
InstanceValidationQualified = no
```
