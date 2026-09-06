# Instance Validation Closure v0

SchemaSchlopf r020 closes instance-validation authority for the exact hash-bound MusicXML 3.1 XSD
profile. It remains a deliberately narrow, read-only, offline validator; this contract creates no
authority for arbitrary XSD 1.0 schemas or unsupported XML processing features.

## Prerequisite authority

The same runtime path must first qualify the exact bound schema bundle, all 141/141 bound simple
types, all 206/206 bound complex types/content models, and the r019 instance runtime model. Any
schema-byte, inventory, reference, or component-model drift fails closed before instance validity is
claimed.

## Final instance semantics

r020 preserves all r019 local validation and adds the document-wide closure required by the bound
profile:

```text
document-wide xs:ID uniqueness
document-wide xs:IDREF target existence
xsi:type
xsi:nil
xsi:schemaLocation
xsi:noNamespaceSchemaLocation
UTF-8 instance bytes
UTF-16LE / UTF-16BE instance bytes with BOM
normal external DOCTYPE syntax plus the qualified internal general-ENTITY subset
```

`xsi:type` is resolved namespace-aware and is accepted only when it names a validly derived type in
the already-qualified bound type profile. It cannot widen the runtime into an unqualified generic
XSD built-in/type universe. A type outside that exact profile fails closed.

The bound MusicXML 3.1 schema profile declares no nillable elements. Therefore `xsi:nil` is invalid throughout this profile, regardless of whether its lexical value is `true` or
`false`, because every bound element declaration has `{nillable} = false`.

`xsi:schemaLocation` and `xsi:noNamespaceSchemaLocation` are validated only as their built-in XSI
attribute value types require. In XSD 1.0, `xsi:schemaLocation` has an anonymous list type whose
item type is `xs:anyURI` and has no length facet; SchemaSchlopf therefore does not invent an
even-item or non-empty validity constraint. Namespace/location pairing belongs to interpretation of
the hint, not to the attribute datatype. These URI values are hints and never replace, augment,
fetch, or gain authority over the three exact locally bound XSD files.

## Persisted-byte and XML boundary

The public authority-bearing entry point validates persisted bytes; no public string-validation bypass
is part of the final API. The final byte profile accepts the XML 1.0 mandatory encodings UTF-8 and UTF-16. UTF-16 requires its byte-order mark. An XML
declaration that contradicts the detected supported encoding fails closed. Other encodings are
reported as unsupported instead of being transcoded through a platform service.

A normal external MusicXML `DOCTYPE` is accepted without fetching its external subset. Internal
general `ENTITY` declarations with literal replacement values and no parameter-entity references are
supported because the local parser resolves them. Other internal DTD declaration kinds (for example `ATTLIST`, `ELEMENT`, `NOTATION`, parameter entities or external
entity declarations) are outside the qualified DTD profile and fail closed instead of being silently
ignored. SchemaSchlopf creates no network or external-resource authority; an instance that requires
an unavailable external entity/resource cannot be promoted to valid by guessing or fetching it.

## Identity boundary

Every value whose effective simple type is `xs:ID` contributes an ID binding; duplicate bindings are
invalid. Every `xs:IDREF` value must resolve to an ID binding in the same validation root. The check
runs only after the complete document has been structurally and lexically validated, so forward
references are allowed.

## Non-mutation

Validation never repairs or rewrites MusicXML, never materializes absent default/fixed attributes,
and performs no PSVI mutation. Detection creates no write authority.

## Final claim

After successful r020 installation the exact maximum claim is:

```text
SchemaBundleQualified                  = yes
SimpleTypeProfileQualified             = yes · 141/141
ComplexTypeProfileQualified            = yes · 206/206
InstanceValidationFoundationQualified  = yes
InstanceValidationQualified            = yes
```

This is the defined SchemaSchlopf completion boundary. No further architectural revision is required
unless a demonstrated defect exists inside this claim or the supported profile is explicitly changed.
