# Development oracle – libxml2 2.15.4

SchemaSchlopf does not link to or require libxml2 at runtime.

The supplied reference source archive is:

```text
libxml2-2.15.4.tar.xz
SHA-256: 98087fd181d9070724f3fbc65c7377db03038eb92bd882374daff44940138821
```

Role:

```text
development reference
differential-test oracle
not normative semantic authority
not runtime dependency
```

Any future differential disagreement must be resolved against W3C XML Schema 1.0
semantics and the exact bound MusicXML 3.1 schema bytes.


## r016 XSD-regex reference boundary

For r016, the relevant source path was reviewed in `xmlregexp.c`, with XSD pattern compilation and
execution call sites in `xmlschemas.c` / `xmlschemastypes.c`. The source is used to understand the
implementation model and as a future differential oracle; no libxml2 code is linked or copied into
SchemaSchlopf.

The oracle is intentionally not followed where its generated Unicode tables exceed the historical
profile baseline. XSD `\d` is implemented for this profile with the Unicode 3.1 `Nd` set (248
codepoints). libxml2 2.15.4 uses a newer Unicode data generation baseline and therefore recognizes
some later `Nd` characters, including U+1946 and U+104A0 ranges. Such disagreement is resolved in
favour of the W3C/profile authority, not by widening SchemaSchlopf to match the oracle.

## r017 union reference boundary

The libxml2 2.15.4 source path was reviewed for union construction and validation. In
`xmlschemas.c`, `xmlSchemaResolveUnionMemberTypes()` resolves the `memberTypes` references first and
then appends local anonymous simple types. `xmlSchemaVCheckCVCSimpleType()` iterates the resulting
member list and stops at the first successful member.

The same validation path documents the key whitespace property: union values are not assigned one
independent global datatype normalization before member selection; the successful member's own
whitespace semantics control its value. SchemaSchlopf implements this profile semantics directly in
Rust and keeps libxml2 strictly as source reference / development oracle, not runtime or normative
authority.

## r018 complex-type/content-model reference boundary

For r018, `xmlschemas.c` was reviewed around complex-type construction, content-model automaton
building, attribute-use construction, and local complex-type validation. The development oracle
confirms the same broad decomposition used by SchemaSchlopf: content particles are compiled from
sequence/choice/group structure, attributes are resolved separately, and simple-content versus
complex-content extension follows distinct base-type paths.

The exact MusicXML 3.1 schema bytes narrow that general machinery substantially: there are no
wildcards, `all` groups, mixed complex types, complex-type restrictions, or schema identity
constraints. SchemaSchlopf therefore qualifies only the exact observed component grammar instead of
porting libxml2's general complex-type engine. libxml2 remains a source reference and later
differential oracle; it is not linked and does not create runtime or normative authority.
