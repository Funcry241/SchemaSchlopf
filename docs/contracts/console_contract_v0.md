# Contract – Console v0

## Purpose

The console is a stable human-readable projection of runtime qualification facts. It is not
an independent authority source and it does not embed stale build/test claims.

## Success state

A successful Phase-1 run must visibly distinguish:

```text
Schema bundle          QUALIFIED
Instance validation    NOT QUALIFIED
RESULT                  SCHEMA PROFILE QUALIFIED
```

The output also binds the profile identifier, schema directory, exact schema byte/hash
summaries, import count, vocabulary inventory, global symbol count, and resolved QName count.

## Qualification failure

A rejected schema bundle must visibly state:

```text
Schema bundle          REJECTED
Instance validation    NOT QUALIFIED
RESULT                  FAIL CLOSED
```

and include the concrete qualification error. Exit code is `1`.

## Invocation error

Invalid CLI arity prints usage and exits with code `2`.

## Prohibited console claims

Until instance validation is separately implemented and qualified, the console must never
print or imply:

```text
Instance validation    QUALIFIED
MusicXML valid
XSD conformance proven for an instance
```

Test counts, Clippy status, and release-gate status are external build evidence and are not
runtime facts in Console v0.
