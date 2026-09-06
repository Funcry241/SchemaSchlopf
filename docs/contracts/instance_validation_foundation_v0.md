# Instance Validation Foundation v0

SchemaSchlopf r019 executes a deliberately incomplete, fail-closed instance-validation foundation
for the exact hash-bound MusicXML 3.1 XSD profile. This contract does not grant full XSD-instance
validity authority.

## Prerequisite authority

The exact schema bundle, complete 141/141 simple-type profile and complete 206/206 complex-type /
content-model profile must qualify first in the same runtime path. r019 then compiles only those
bound schema bytes into its owned runtime model.

## Runtime model closure

The exact compiled inventory is:

```text
133 named simple types
199 named complex types
24 model-group definitions
45 attribute-group definitions
10 global XML/XLink attributes
2 global MusicXML root elements
```

An inventory mismatch is a foundation qualification failure. There is no generic fallback schema
model.

## Local instance semantics

r019 executes:

```text
exact document-root declaration selection
namespace-aware element and attribute names
sequence / choice / model-group particles
minOccurs / maxOccurs including unbounded
direct complex content
complexContent extension
simpleContent extension
element-only text rejection except XML whitespace
required attributes
attribute groups and imported XML/XLink attribute references
simple-type restrictions and unions
enumeration value-space comparison
numeric bounds
pattern and minLength facets
attribute fixed constraints
attribute default/fixed datatype validity
```

Default or fixed attributes that are absent remain absent. The validator may use their declarations
for validity checks but performs no PSVI augmentation and no mutation.

## Persisted-byte boundary

The public foundation accepts instance bytes. r019 supports UTF-8 bytes only; any other byte
encoding fails closed rather than being transcoded by a platform service. A string entry point exists
for tests and internal callers, but no success from r019 may be promoted to full instance-validation
authority.

## Explicit closure left for r020

The following remain outside r019 authority:

```text
document-wide ID uniqueness
document-wide IDREF closure
xsi:type processing
xsi:nil processing
encoding support required for final bound instance semantics
final end-to-end/differential instance qualification
```

Any `xsi:*` attribute encountered by r019 fails closed as an unsupported instance feature.

## Claim boundary

After successful r019 installation the maximum claim is:

```text
SchemaBundleQualified                  = yes
SimpleTypeProfileQualified             = yes
ComplexTypeProfileQualified            = yes
InstanceValidationFoundationQualified  = yes
InstanceValidationQualified            = no
```
