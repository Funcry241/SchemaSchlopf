# Third-party notices

SchemaSchlopf code is licensed under the MIT License. The bound normative schema files below retain
their upstream copyright and licensing terms; they are not relicensed as SchemaSchlopf code.

## MusicXML 3.1

The bound files under:

```text
docs/normative_sources/musicxml/3.1/schema/
```

originate from the MusicXML 3.1 publication of the W3C Music Notation Community Group. The
`musicxml.xsd` and `xlink.xsd` files contain their upstream copyright notice:

```text
Copyright © 2004-2017 the Contributors to the MusicXML Specification
```

and identify the W3C Community Final Specification Agreement (FSA):

```text
https://www.w3.org/community/about/agreements/final/
```

The MusicXML 3.1 Final Community Group Report is:

```text
https://www.w3.org/2017/12/musicxml31/
```

The exact bound file hashes remain authoritative in
`docs/normative_sources/musicxml/3.1/schema_profile_manifest.md`.

## MusicXML 4.0

The bound files under:

```text
docs/normative_sources/musicxml/4.0/schema/
```

originate from the MusicXML 4.0 publication of the W3C Music Notation Community Group. The
`musicxml.xsd` and `xlink.xsd` files contain their upstream copyright notice:

```text
Copyright © 2004-2021 the Contributors to the MusicXML Specification
```

and identify the same W3C Community Final Specification Agreement (FSA).

The MusicXML 4.0 Final Community Group Report is:

```text
https://www.w3.org/2021/06/musicxml40/
```

The exact bound file hashes remain authoritative in
`docs/normative_sources/musicxml/4.0/schema_profile_manifest.md`.

## W3C XML namespace schema

Both bound profiles also contain the exact `xml.xsd` byte sequence required by the MusicXML schema
bundle. Its upstream text identifies W3C XML namespace resources and is preserved byte-for-byte.
SchemaSchlopf does not modify or claim authorship of that file.

## Rust dependencies

Rust dependency versions are pinned by `Cargo.lock`. Each dependency remains subject to its own
upstream license. SchemaSchlopf does not relicense dependency code. The repository intentionally
uses no libxml2 runtime; libxml2 is documented only as a development/differential reference oracle.

This notice is informational and does not replace the license notices embedded in third-party
files or the upstream license terms themselves.
