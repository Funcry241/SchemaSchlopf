# Contract – Bound Schema Profile Qualification

## Purpose

SchemaSchlopf qualifies one of two exact, local MusicXML score-schema bundles before any simple,
complex or instance semantics may acquire authority:

```text
MusicXML 3.1
MusicXML 4.0
```

It does **not** infer support from schema shape or an instance `version` attribute.

## Inputs

Exactly three files per profile:

```text
docs/normative_sources/musicxml/<profile>/schema/musicxml.xsd
docs/normative_sources/musicxml/<profile>/schema/xml.xsd
docs/normative_sources/musicxml/<profile>/schema/xlink.xsd
```

Exact lengths and SHA-256 values are bound in the corresponding `schema_profile_manifest.md` and
`src/profile.rs`.

## Profile selection

`qualify_bound_schema_bundle(...)` reads `musicxml.xsd` and recognizes a profile only when its exact
byte length and SHA-256 match a bound profile. It then independently verifies all three files
against that profile. A mixed 3.1/4.0 directory, modified byte, unknown release or merely plausible
schema fails closed.

Profile-specific entry points may demand 3.1 or 4.0 explicitly, but they perform the same exact-byte
qualification and cannot widen authority.

## Required proof

Qualification succeeds only if all of the following hold:

1. all three byte lengths match the selected bound profile;
2. all three SHA-256 values match the selected bound profile;
3. all three files parse as UTF-8 XML and have `xs:schema` roots;
4. their target namespaces match the selected profile;
5. every XSD-namespace element belongs to the exact supported vocabulary;
6. every attribute on an XSD element belongs to the exact observed profile vocabulary;
7. the complete XSD element and attribute inventories equal the selected profile inventories;
8. the only two imports are the exact XML/XLink import pairs;
9. both import URLs are mapped to the already loaded local bound files; no network access exists;
10. every QName-valued `type`, `base`, `ref`, and `memberTypes` occurrence is collected;
11. every prefix is bound in the source schema context;
12. every reference resolves either to one of the same 13 bound XSD built-in types or to a
    matching global declaration in the three loaded schemas;
13. the total resolved QName-reference count equals the exact selected profile inventory:
    1,371 for MusicXML 3.1 or 1,478 for MusicXML 4.0.

Any mismatch fails closed.

## Offline resource table

```text
http://www.musicxml.org/xsd/xml.xsd
  -> local xml.xsd
  namespace http://www.w3.org/XML/1998/namespace

http://www.musicxml.org/xsd/xlink.xsd
  -> local xlink.xsd
  namespace http://www.w3.org/1999/xlink
```

Every other external schema resource is rejected.

## Authority boundary

Schema-bundle qualification alone creates no instance-validity claim. Full instance authority is
created only by the already-qualified simple-type, complex-type and persisted-byte validation path
for the selected exact profile. No schema hint or network resource can replace the bound bytes.
