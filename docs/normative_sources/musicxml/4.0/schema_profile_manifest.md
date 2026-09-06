# MusicXML 4.0 normative score-schema profile

Profile binding:

```text
MusicXML version: 4.0
Publication:      W3C MusicXML 4.0 (2021)
Bundle ID:        musicxml-4.0-w3c-2021-06
Scope:            score-partwise / score-timewise XSD validation
```

Exact files copied byte-for-byte from the user-supplied `musicxml-4.0.zip`:

| file | bytes | SHA-256 |
|---|---:|---|
| `musicxml.xsd` | 379505 | `bfe37ed25a9ec00e6f2591d53df260b84efe12aed209ba3ac0a76f9287665a99` |
| `xml.xsd` | 5695 | `616a3077df5cfc954ac74a75abe9697b95eef7a85dbe09367d995a483e840eb5` |
| `xlink.xsd` | 2280 | `6e601f8eeb41618b50e4c7f944dff754e57ea43b602755470dda24c9c2f6df92` |

The `musicxml.xsd` embedded documentation identifies itself as MusicXML 4.0 and as the W3C XSD
for the score-partwise and score-timewise document elements. Qualification authority is bound to
the exact bytes and hashes above, not to a mutable URL or release label.

The uploaded distribution also contains DTDs, container/opus/sounds schemas, transforms and other
release material. Those files are intentionally outside this SchemaSchlopf score-validation profile.
Adding them later would be a separate explicit profile change.

Changing any bound byte creates a different profile and fails this qualification.
