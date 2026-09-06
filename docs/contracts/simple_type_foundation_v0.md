# SimpleType Validation Foundation v0

SchemaSchlopf implements simple-type semantics only for the exact hash-bound MusicXML 3.1 schema
profile. Unsupported semantics fail closed.

## Normative basis

Primary datatype and restriction authority is W3C XML Schema Part 2: Datatypes, Second Edition.

For `xs:anyURI`, the historical r012 boundary remains:

```text
XSD whiteSpace=collapse
→ XLink 1.0 Section 5.4 URI-reference escaping
→ RFC 2396 URI-reference grammar
→ amended by RFC 2732 for bracketed IPv6 literals
```

No later URI standard silently replaces that bound XSD 1.0 definition.

## Built-in datatype boundary

All thirteen built-ins referenced by the bound MusicXML 3.1 schemas have datatype-level
semantics:

```text
xs:string
xs:token
xs:decimal
xs:integer
xs:nonNegativeInteger
xs:positiveInteger
xs:NMTOKEN
xs:NCName
xs:ID
xs:IDREF
xs:language
xs:date
xs:anyURI
```

Unknown built-ins still fail closed.

## White-space, name, numeric, date and URI semantics

The semantics established in r006-r012 remain unchanged:

- `xs:string` preserves its lexical value;
- collapse uses exactly XSD whitespace `#x9`, `#xA`, `#xD`, `#x20`;
- XML name datatypes preserve the historical XML/XSD 1.0 character boundary;
- decimal and integer semantics do not narrow into machine numeric types;
- `xs:date` has no platform year bound and preserves XSD 1.0 BCE/year-zero rules;
- `xs:anyURI` follows the historical XLink/RFC 2396 + RFC 2732 boundary.

Document-level ID uniqueness and IDREF target existence remain outside datatype semantics.

## r013 enumeration restriction semantics

XSD 1.0 `enumeration` constrains the **value space** of the base datatype.

Accordingly, r013 requires:

1. every enumeration facet lexical to parse successfully as its base datatype;
2. the candidate lexical to parse successfully as that same base datatype;
3. the resulting candidate value to equal one of the resulting enumeration values.

Raw lexical equality is not sufficient. For example, an `xs:token` restriction compares values
after XSD whitespace collapse, while an `xs:string` restriction preserves spaces.

The exact MusicXML 3.1 bundle contains this complete enumeration-only/direct-built-in subset:

```text
97 restrictions
604 enumeration values

base xs:string   45 restrictions
base xs:token    48 restrictions
base xs:NMTOKEN   3 restrictions
base xs:NCName    1 restriction
```

r013 qualifies this subset at runtime only after the exact schema bundle itself qualifies.
A different schema byte set cannot acquire authority merely by presenting similar restriction
syntax.

## r014 direct numeric-bound restriction semantics

XSD 1.0 `minInclusive`, `maxInclusive`, and `minExclusive` constrain the ordered value space.
r014 therefore parses each facet value through the same base datatype as the candidate and compares
the resulting values rather than lexical strings.

The exact direct-built-in subset of the bound MusicXML 3.1 bundle is:

```text
14 restrictions
25 bound facets

base xs:decimal             5 restrictions
base xs:integer             2 restrictions
base xs:nonNegativeInteger  1 restriction
base xs:positiveInteger     6 restrictions
```

Decimal and integer comparisons remain arbitrary-precision string-based value comparisons; no
machine integer or floating-point range becomes part of XSD semantics.

The bundle contains one additional numeric-bound restriction, `positive-divisions`, whose base is
the named simple type `divisions`. r014 deliberately leaves that rule outside qualification until
named simple-type resolution exists.

## r015 named restriction-chain semantics

XSD 1.0 permits a restriction base to be an already derived simple type. The resulting datatype
inherits the base type's value and lexical spaces, further constrained by any newly specified
facets.

The exact bound MusicXML 3.1 profile contains thirteen facetless named restrictions whose bases are
already implemented XSD built-ins:

```text
distance-type      -> xs:token
divisions          -> xs:decimal
fifths             -> xs:integer
glyph-type         -> xs:token
line-width-type    -> xs:token
millimeters        -> xs:decimal
mode               -> xs:string
semitones          -> xs:decimal
smufl-glyph-name   -> xs:NMTOKEN
staff-line         -> xs:integer
staff-number       -> xs:positiveInteger
string-number      -> xs:positiveInteger
tenths             -> xs:decimal
```

r015 qualifies all thirteen as exact base aliases and exposes value parsing through those bases.

The sole named-base numeric restriction is:

```text
positive-divisions
  base = divisions
  minExclusive = 0
```

r015 resolves `divisions -> xs:decimal` and applies the existing arbitrary-precision numeric
value-space comparison. This closes the complete bound numeric-restriction inventory at:

```text
15/15 numeric-bound restrictions
26 numeric bound facets
```

No pattern-bearing named chain is admitted by this qualification.

## r016 remaining restriction-facet semantics

The bound profile contains exactly ten `xs:pattern` restrictions and one `xs:minLength` restriction.
r016 qualifies only this exact inventory after the schema bundle, built-in datatype, enumeration,
numeric-bound, and named-base qualification stages succeed.

The ten bound regular expressions are:

```text
color                         #[\dA-F]{6}([\dA-F][\dA-F])?
comma-separated-text         [^,]+(, ?[^,]+)*
smufl-accidental-glyph-name  acc\c+
smufl-coda-glyph-name        coda\c*
smufl-lyrics-glyph-name      lyrics\c+
smufl-pictogram-glyph-name   pict\c+
smufl-segno-glyph-name       segno\c*
time-only                     [1-9][0-9]*(, ?[1-9][0-9]*)*
yyyy-mm-dd                    [^:Z]*
ending-number                 ([ ]*)|([1-9][0-9]*(, ?[1-9][0-9]*)*)
```

For this exact profile the matcher supports only the XSD 1.0 regex grammar features those
expressions require: literals, character classes and negation, ranges, grouping, alternation,
`?`, `*`, `+`, exact `{n}`, `\c`, and `\d`. Unsupported syntax remains fail-closed. Matching is
against the complete lexical representation as required by XSD regular-expression semantics.

`\c` reuses the project's historical XML 1.0 Second Edition `NameChar` implementation. `\d` is
bound to the Unicode 3.1 General Category `Nd` set used for the profile baseline: 248 codepoints.
This deliberately does not copy libxml2 2.15.4's newer generated Unicode table. In particular, a
newer digit such as U+1946 does not acquire profile authority merely because the development oracle
accepts it.

Facet evaluation occurs after parsing through the restriction base datatype, so each base type
retains its existing whitespace and lexical/value-space semantics.

The sole `minLength` rule is:

```text
measure-text
  base = xs:token
  minLength = 1
```

Length is measured in normalized XML characters (`char`/Unicode scalar values in the accepted XML
input), not UTF-8 bytes. Therefore whitespace-only token lexemes collapse to the empty string and
fail this facet.

## Explicit non-scope

r016 still does not qualify:

```text
union
complex types
content models
validation-root ID/IDREF constraints
MusicXML instance validation
```

Therefore:

```text
SchemaBundleQualified       = yes
BuiltInDatatypeCoverage     = 13/13
EnumerationSubsetQualified  = 97/97 enum-only direct-builtin restrictions
NumericBoundsQualified       = 15/15 restrictions · 26 facets
NamedBaseAliasesQualified      = 13/13
PatternRestrictionsQualified   = 10/10
MinLengthRestrictionsQualified = 1/1
SimpleTypeProfileQualified     = no
InstanceValidationQualified = no
```

## r017 union semantics and complete simple-type closure

The exact bound schema bundle contains five and only five `xs:union` simple types:

```text
musicxml.xsd
  font-size
    memberTypes: xs:decimal css-font-size

  number-or-normal
    memberTypes: xs:decimal
    anonymous member: xs:token enumeration "normal"

  positive-integer-or-empty
    memberTypes: xs:positiveInteger
    anonymous member: xs:string enumeration ""

  yes-no-number
    memberTypes: yes-no xs:decimal

xml.xsd
  anonymous language-or-empty union
    memberTypes: xs:language
    anonymous member: xs:string enumeration ""
```

XSD union member order is semantically significant. r017 therefore constructs members in this
order:

```text
1. QNames in the `memberTypes` attribute, in their declared attribute order
2. anonymous `xs:simpleType` children, in document order
```

Validation supplies the original union lexical form to each member. Each member applies its own
already qualified datatype/restriction whitespace and value-space semantics. The first member that
validates determines the resulting atomic value and its member index.

There is deliberately no global pre-normalization of a union lexical. This distinction is required
for the two `xs:string` empty-string members. For example:

```text
positive-integer-or-empty
  ""   -> anonymous xs:string member succeeds
  " "  -> xs:positiveInteger collapses to empty and fails;
          xs:string preserves one space and therefore also fails
```

The same rule applies to the anonymous union in `xml.xsd`.

r017 then performs an explicit complete simple-type inventory closure over the exact bound bytes:

```text
141 simpleType elements
  136 restriction varieties
     97 enumeration restrictions
     15 numeric-bound restrictions
     13 facetless named aliases
     10 pattern restrictions
      1 minLength restriction
    5 union varieties
    0 list varieties
```

Every restriction family must independently requalify before the union/closure result is returned.
The per-file simple-type inventory must remain exactly:

```text
musicxml.xsd  135 = 131 restrictions + 4 unions
xml.xsd         3 =   2 restrictions + 1 union
xlink.xsd       3 =   3 restrictions + 0 unions
```

Only after all of those conditions hold may runtime report:

```text
SchemaBundleQualified       = yes
SimpleTypeProfileQualified  = yes · 141/141
InstanceValidationQualified = no
```

This milestone creates no complex-type, content-model, identity-constraint, root-selection, or
MusicXML-instance validation authority.
