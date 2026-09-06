# Complex Type / Content Model Foundation v0

SchemaSchlopf qualifies complex-schema semantics only for the exact hash-bound MusicXML 3.1 schema
profile. r018 creates a schema-component/content-model qualification boundary; it still does not
validate MusicXML instance bytes.

## Prerequisite authority

r018 succeeds only after the exact three-file schema bundle and the complete 141/141 simple-type
profile qualify again in the same runtime proof path.

## Exact bound complex surface

The three schema files contain exactly:

```text
206 complexType
  199 named
    7 anonymous

125 direct complex types
 77 simpleContent + extension
  4 complexContent + extension

111 sequence
 32 choice

24 global model-group declarations
60 model-group references

45 global attribute-group declarations
325 attribute-group references

447 xs:element nodes
  2 global MusicXML roots
445 local declarations

327 xs:attribute nodes
 10 global XML/XLink attributes
317 local declarations / references
```

The two global MusicXML elements are exactly `score-partwise` and `score-timewise`; both retain the
bound `block="extension substitution"` and `final="#all"` declarations.

## Form and namespace boundary

The exact schema defaults are:

```text
musicxml.xsd  elementFormDefault=qualified   attributeFormDefault=unqualified
xml.xsd       no explicit form defaults; global declarations use the XML target namespace
xlink.xsd     elementFormDefault=qualified   attributeFormDefault=qualified
```

QName resolution preserves the predefined `xml` namespace binding even when a parser does not
surface it through ordinary namespace lookup.

## Content-model grammar boundary

The bound profile requires only:

```text
sequence
choice
global group declaration / group ref
minOccurs non-negative integer
maxOccurs non-negative integer | unbounded
```

There are no `xs:all` or `xs:any` particles. Every global model group contains one sequence. The
model-group dependency graph is acyclic.

## Complex derivation boundary

All 77 simple-content derivations are extensions of already qualified simple types. All four
complex-content derivations are extensions of already declared complex types. There are no bound
complex-type restrictions. The complex-content extension graph is acyclic.

## Attribute boundary

The exact profile contains required and optional attribute uses, 16 default value constraints and
one fixed value constraint. Attribute references resolve only to the ten bound global XML/XLink
attribute declarations. Attribute-group references resolve to the exact 45 global groups and the
attribute-group dependency graph is acyclic.

r018 qualifies this declaration surface and its dependency/occurrence structure. Applying required,
default/fixed and datatype rules to actual instance attributes remains instance-validation work.

## Explicit non-scope

r018 does not create authority for:

```text
MusicXML instance validation
content-model execution against instance children
attribute validation against instance attributes
xsi:type / xsi:nil processing
ID uniqueness
IDREF target existence
PSVI augmentation or repair
```

The exact bound XSD bytes contain no `xs:key`, `xs:keyref`, `xs:unique`, `xs:any`, `xs:anyAttribute`,
`xs:all`, substitution-group declarations or mixed complex types; r018 therefore introduces no
semantics for those constructs.
