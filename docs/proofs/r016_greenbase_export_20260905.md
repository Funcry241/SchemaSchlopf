# r016 GreenBase export proof · 2026-09-05

The assistant export supplied after the successful r016 Take is:

```text
assistant_export_latest(20260905-125648).zip
SHA-256: 02b0ffd8165717c5c48eb7c842925d79533a655bc089d02a4461236379a201fb
```

Its handoff identifies:

```text
version=0.1.0
revision=r016
name=RemainingRestrictionFacetFoundation
source_tree_seal_verified=yes
sealed_source_files=56
```

The exported `SOURCE_MANIFEST.sha256` file has SHA-256:

```text
74d2fba869bb52f54f1efade12b910bd3bb5e4dcc4805c83875e5b6a4cf7ebfa
```

All 56 manifest-declared source files were independently rehashed from the export and matched
exactly. By the Take contract, this assistant export is produced only after the installed candidate
has passed the post-install Rust gates and source seal.

Therefore r016 is the sealed GreenBase for construction of r017. This proof creates no instance
validation authority.
