# MusicXML 4.0 Profile Closure v0

SchemaSchlopf r021 extends the completed r020 validator with a second exact, hash-bound score-schema
profile: MusicXML 4.0. It preserves the complete MusicXML 3.1 claim and does not widen SchemaSchlopf
into a generic XSD validator.

## Why r021 is legitimate after the r020 completion boundary

r020 was complete for its explicitly supported MusicXML 3.1 profile. The architecture permits a
later revision only for a demonstrated defect or an explicit supported-profile change. MusicXML 4.0
is such an explicit profile change; it does not retroactively make r020 incomplete.

## Exact new authority

The new profile consists only of:

```text
docs/normative_sources/musicxml/4.0/schema/musicxml.xsd
docs/normative_sources/musicxml/4.0/schema/xml.xsd
docs/normative_sources/musicxml/4.0/schema/xlink.xsd
```

with exact SHA-256 values:

```text
musicxml.xsd  bfe37ed25a9ec00e6f2591d53df260b84efe12aed209ba3ac0a76f9287665a99
xml.xsd       616a3077df5cfc954ac74a75abe9697b95eef7a85dbe09367d995a483e840eb5
xlink.xsd     6e601f8eeb41618b50e4c7f944dff754e57ea43b602755470dda24c9c2f6df92
```

The profile is selected only by exact `musicxml.xsd` byte length and SHA-256 and then all three
files are requalified against their own exact lengths, hashes, namespaces, inventories and
references. Unknown or mixed bundles fail closed. No version-string heuristic creates authority.

## XSD-language boundary

MusicXML 4.0 uses the same 23 XSD construct classes and the same 19 observed XSD attribute classes
as the qualified MusicXML 3.1 score profile. The 4.0 inventories are larger but introduce no new
XSD-language class requiring a second validator architecture.

Key 4.0 inventory values:

```text
XSD nodes                         4108
QName references                 1478
Simple types                     153 = 148 restrictions + 5 unions
Complex types                    231
Model-group definitions            27
Attribute-group definitions        46
Global elements                     2
Global attributes                  10
```

## New simple-type chains that must be proved

Two 4.0 enumeration restrictions derive from named enumeration types rather than directly from an
XSD built-in:

```text
system-relation  -> system-relation-number
swing-type-value -> note-type-value
```

Qualification verifies that each derived enumeration lexical is a member of the base type value
space before accepting the derived restriction.

MusicXML 4.0 also adds the facetless named restriction:

```text
font-family -> comma-separated-text -> xs:token + pattern
```

and therefore requires inherited pattern semantics rather than treating `font-family` as a plain
string/token alias. Further 4.0 changes inside already-qualified semantics include
`staff-line -> xs:positiveInteger`, `staff-line-position -> xs:integer`,
`milliseconds -> xs:nonNegativeInteger`, the expanded SMuFL accidental pattern, and the new
`smufl-wavy-line-glyph-name` pattern.

## Complete 4.0 simple-type closure

The exact 4.0 score profile contains:

```text
153 simple types
148 restrictions
  5 unions
104 enumeration restrictions / 633 enumeration values
 16 direct numeric restrictions including positive-divisions / 28 numeric facets total
 16 facetless named aliases
 11 pattern restrictions
  1 minLength restriction
```

The same 13 XSD built-in datatypes qualified for 3.1 are sufficient for 4.0.

## Instance-validation boundary

The productive instance runtime remains the r020 persisted-byte validator. Its schema model is
compiled from whichever exact bound profile first qualifies. The same document-wide ID/IDREF,
`xsi:*`, UTF-8/UTF-16, offline DOCTYPE/entity, content-model and read-only boundaries remain in
force. MusicXML 4.0 adds no repair, mutation, network, schema-hint or platform authority.

The public productive boundary remains:

```text
compile_bound_instance_validator(schema_dir)
validate_bytes(persisted_bytes)
```

## Preserved 3.1 authority

The existing three MusicXML 3.1 XSD files and their hashes are unchanged. r021 must continue to
qualify and validate the complete 3.1 profile. Supporting 4.0 is additive, not a replacement.

## Explicit non-scope

r021 does not claim:

```text
arbitrary XSD 1.0
XSD 1.1
MusicXML container.xsd / opus.xsd / sounds.xsd
DTD validation
network schema resolution
repair or writer authority
automatic conversion between MusicXML versions
```

## Promotion status

r021 completed this contract and was subsequently exported as a sealed GreenBase. The read-only
verification evidence is recorded in `docs/proofs/r021_greenbase_export_20260906.md`. Later
publication-only revisions may inherit this validator authority unchanged but cannot widen it.
