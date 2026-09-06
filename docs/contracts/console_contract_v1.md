# Contract – Console v1

## Purpose

The normal console is a concise human-readable projection of runtime proof facts. It is not an
authority source and does not embed stale build/test claims.

## Default view

`run.cmd` prints the final exact-profile proof boundary for the selected bound schema directory.
The repository default remains MusicXML 3.1; an explicitly supplied exact 4.0 schema directory
projects the corresponding 4.0 counts.

```text
SCHEMA
  Profile       MusicXML 3.1 · hash-bound
  Bundle        QUALIFIED
  Sources       3/3 exact
  Imports       2/2 local
  QNames        1371/1371 resolved

SIMPLE TYPES
  Built-ins     13/13 implemented
  Enum rules    97/97 qualified · 604 values
  Num bounds    15/15 qualified · 26 facets
  Named bases   13/13 qualified
  Patterns      10/10 qualified
  Min length    1/1 qualified
  Unions        5/5 qualified
  Profile       QUALIFIED · 141/141

COMPLEX TYPES
  Types         206/206 qualified
  Content       125 direct · 77 simple ext · 4 complex ext
  Model groups  24 defs · 60 refs
  Attr groups   45 defs · 325 refs
  Nodes         447 elements · 327 attributes
  Profile       QUALIFIED

INSTANCE
  Foundation    QUALIFIED · local structure + values
  Validation    QUALIFIED

RESULT          INSTANCE VALIDATOR QUALIFIED
DETAILS         run.cmd --details
```

For MusicXML 4.0 the same fields are rendered dynamically from its independently qualified
inventories (including 104 enumeration restrictions / 633 values, 153 simple types and 231 complex
types). The success projection is legal only after the same runtime path has qualified the exact
selected schema bundle, complete simple-/complex-type surfaces and the compiled final instance
validator. Each summary fact is projected once.

## Detail view

`run.cmd --details` prints the same qualification boundary plus full schema bundle identifier,
schema directory, inventory counts, and exact source byte provenance. The detail view creates no
additional authority.

## Qualification failure

A rejected qualification must visibly state:

```text
Schema        REJECTED
Instance      NOT QUALIFIED
RESULT        FAIL CLOSED
```

and include the concrete qualification error.

## Claim boundary

`INSTANCE VALIDATOR QUALIFIED` means only the exact profile named in the same console projection:
MusicXML 3.1 under `instance_validation_closure_v0.md`, or MusicXML 4.0 under that preserved instance
closure plus `musicxml40_profile_closure_v0.md`. It includes the qualified type/content model,
document-wide ID/IDREF closure, supported XSI built-ins, and declared persisted-byte boundary. It
does not mean arbitrary XSD 1.0 schemas, network schema discovery, repair, mutation, or wider
XML/XSD processing authority.
