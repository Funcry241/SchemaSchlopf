# r021 GreenBase export proof · 2026-09-06

The user supplied `assistant_export_latest(20260906-112156).zip` as the current SchemaSchlopf
assistant export.

Read-only verification of that exact export established:

```text
VERSION
  version=0.1.0
  revision=r021
  name=MusicXml40ProfileClosure

EXPORT_MANIFEST.sha256 entries: 73/73 matching
SOURCE_MANIFEST.sha256 entries:  71/71 matching
SOURCE_MANIFEST.sha256 file SHA-256:
  0d573e5e03fb2831de14d77f7f16b0e65776e8ae2637010431fdd48888b3ed82
assistant export ZIP SHA-256:
  ecfedb2d3407a918ba93ea92086de5a52c9bfbec401d4248caf31608c67ef64a
```

The exported `VERSION` states all qualification flags as true, including
`instance_validation_qualified=true`.

The export contains the exact bound MusicXML 3.1 and MusicXML 4.0 score-schema profile bytes and
identifies r021 as `MusicXml40ProfileClosure` over r020 `InstanceValidationClosure`.

This read-only export proof confirms r021 as the sealed base used to construct r022. It adds no new
XSD, MusicXML, repair or publication authority by itself.
