# Security policy and boundary

SchemaSchlopf is designed as a deterministic, offline, fail-closed validator for explicitly bound
MusicXML score-schema profiles. Security claims are limited to that architecture.

## What SchemaSchlopf does

- resolves only the explicitly bound local schema bundle;
- performs no network fetches;
- does not use `xsi:schemaLocation` or `xsi:noNamespaceSchemaLocation` to replace bound authority;
- does not expose an external schema resolver;
- performs no repair or mutation of the validated document;
- rejects unsupported schema/profile surfaces fail closed;
- validates the supplied persisted XML bytes rather than a separately reconstructed output string.

## DTD and entity boundary

The XML parser is invoked with DTD syntax enabled because the qualified persisted-byte closure
supports a deliberately limited local DTD/entity surface. SchemaSchlopf then verifies that the
observed DTD/entity usage is inside that qualified boundary. Unsupported external or otherwise
unqualified dependencies fail closed. No external resource is fetched.

## Resource-exhaustion boundary

SchemaSchlopf is **not** a general resource sandbox for arbitrarily large or adversarial XML.
Although its own schema/content-model recursion is bounded and its parser rejects recursive entity
loops, the public validator currently imposes no independent maximum input-byte size, wall-clock
budget or caller-visible memory budget.

Applications processing untrusted input should therefore impose suitable limits before and around
`validate_bytes(...)`, for example:

- maximum accepted file size;
- process/container memory limits where appropriate;
- execution-time or request budgets appropriate to the surrounding service.

A resource-limit feature should be added to SchemaSchlopf itself only if a concrete supported-use
requirement establishes that new product scope; lack of such a feature does not widen the current
validation claim.

## Reporting a security issue

Do not include secrets, private MusicXML documents or customer data in a public issue. Until a
project-specific private disclosure channel is configured, report only reproducible issues that can
be demonstrated with synthetic/minimized inputs and omit sensitive material.
