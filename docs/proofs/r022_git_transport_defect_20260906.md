# r022 Git transport defect proof · 2026-09-06

The user supplied the sealed r022 assistant export
`assistant_export_latest(20260906-120639).zip`.

Independent byte verification established:

```text
EXPORT_MANIFEST.sha256 entries: 79/79 matching
SOURCE_MANIFEST.sha256 entries:  77/77 matching
SOURCE_MANIFEST.sha256 file SHA-256:
  b5837629c3850d35359ba8a00d65fc30260c52e3a7467884afcd64c50e3a4292
assistant export ZIP SHA-256:
  b2c3553b39b0ae1dd2d25065cb0132cce1ab67cc9723423c8b540590983adb77
```

A disposable local Git repository was then created from those exact r022 managed bytes using Git
2.47.3. The committed tree was freshly cloned twice and every managed path was compared against the
r022 `SOURCE_MANIFEST.sha256`.

Observed result:

```text
clone core.autocrlf=false: 4 mismatches / 77 managed files
clone core.autocrlf=true:  70 mismatches / 77 managed files
```

The four `core.autocrlf=false` mismatches were:

```text
docs/normative_sources/musicxml/3.1/schema/musicxml.xsd
docs/normative_sources/musicxml/3.1/schema/xlink.xsd
docs/normative_sources/musicxml/4.0/schema/musicxml.xsd
docs/normative_sources/musicxml/4.0/schema/xlink.xsd
```

Those files are CRLF-bound in the qualified source tree and were normalized when committed without
an explicit repository attribute policy. Under `core.autocrlf=true`, most LF repository text files
were rewritten to CRLF on checkout, proving that XSD-only protection would not preserve the
repository-wide GreenBase seal.

This proof demonstrates a Git publication/transport defect in r022. It does not invalidate r022
validator semantics and creates no XSD or MusicXML authority.
