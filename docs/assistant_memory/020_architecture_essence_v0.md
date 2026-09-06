# SchemaSchlopf Architecture Essence v0

## S00 – Repository before memory
Chat, handovers and memory are orientation only. Current repository contracts,
source and fresh proof artifacts determine project truth.

## S01 – Validation only
SchemaSchlopf is a read-only validator/proof component. It is not a writer or repair layer.

## S02 – Exact schema bytes
Each supported profile is bound to exact local schema bytes and hashes. r021 supports the
completed MusicXML 3.1 score profile plus the separately bound MusicXML 4.0 score profile.

## S03 – Unsupported means fail-closed
An unsupported XSD construct, XSD attribute, built-in type, QName reference context,
resource, or profile drift is a qualification failure, never a warning-and-continue path.

## S04 – No network
Schema imports are resolved only through the explicit local binding table. No URL is fetched.

## S05 – XSD validity is not MusicXML policy
XSD validity does not imply a particular MusicXML `version` attribute, musical correctness,
renderer fidelity, or EtuSchlopf semantic preservation.

## S06 – Detection creates no repair authority
A validation violation describes a detected property only. It grants no write authority.

## S07 – Persisted bytes are the proof subject
Future instance validation must bind to the exact persisted document bytes.

## S08 – Oracle is not authority
libxml2 may be a differential-test oracle. W3C XSD 1.0 semantics and the exact bound
MusicXML schema bytes remain the semantic basis.

## S09 – Differential disagreement fails qualification
A differential disagreement must be resolved before release; it is never settled by
majority vote or silent compatibility behavior.

## S10 – No platform authority
Schema semantics must not depend on Windows, PowerShell, .NET, MSXML, or platform services.

## S11 – Small profile, complete semantics
SchemaSchlopf claims only explicitly enumerated, exact bound MusicXML score-XSD profiles. Each
profile must be completely qualified before instance-validation authority is exposed for it.

## S12 – Proof does not create truth
Reports may only expose facts actually established by the implementation and its proof path.

---

Current completed validator boundary established by r021:

```text
MusicXML 3.1 score-schema bundle        = complete / exact bound profile
MusicXML 4.0 score-schema bundle        = complete / exact bound profile
3.1 Simple / Complex                    = 141/141 · 206/206
4.0 Simple / Complex                    = 153/153 · 231/231
InstanceValidationQualified             = yes for each exact qualified profile
```

r022 completed the publication/test-root surface while preserving validator authority. A later Git
round-trip demonstrated a separate byte-transport defect. r023 supplied the required fail-closed
root-path admission bridge. r024 closes that defect with repository-wide `* -text`, a conventional
root `LICENSE`, and a fresh-clone proof with zero managed-source mismatches for
`core.autocrlf=false`, `input`, and `true`. Runtime validation and validator authority remain
unchanged.

## S13 – Take installation is base-byte-bound and reversible

Repository revisions are applied only as manifest-declared deltas bound to the exact expected
base bytes and a repository-wide `SOURCE_MANIFEST.sha256` seal. Unknown tree paths, undeclared bytes, dependency/normative authority widening, and
ambiguous candidates fail closed. A failed installed candidate is rolled back to the exact prior
bytes and does not become project history.

## S14 – One-command Take completion

The productive user workflow for installing the next revision is exactly:

```text
run.cmd --take
```

The Take is auto-discovered fail-closed. A successful Take is not declared complete until all
post-install gates pass and `assistant_export_latest.zip` has been regenerated from the newly
sealed GreenBase in the project root. The generated export remains outside source authority.

## S15 – XSD numeric semantics do not narrow into machine numbers

SchemaSchlopf must not create an undocumented range or precision boundary by using fixed-width
machine integers or floating-point values as XSD numeric authority. Bound decimal/integer values
are represented in a form that preserves the XSD value space required by the implemented profile.


## S16 – Local instance execution does not create document-wide validity

Executing the qualified local schema model against element/attribute/content bytes creates only
local foundation evidence. `InstanceValidationQualified = yes` additionally requires the proven
document-wide identity, XSI and persisted-byte closure. Unsupported semantics fail closed rather
than being ignored.

## S17 – Completion is an architecture property

SchemaSchlopf is complete when every explicitly supported exact profile is fully qualified.
Completion does not require growing into a generic XSD/XML implementation. r020 completed the 3.1
profile. r021 exists only because MusicXML 4.0 was explicitly added as a supported score profile.
After that profile was closed by r021, further validator Takes again require a demonstrated defect or
another explicit profile change. A publication-only Take may change repository/distribution surfaces without
reopening the completed validator boundary.


## S18 – Exact profile selection

Supporting multiple profiles does not create heuristic schema discovery. A profile is selected by
its exact bound schema bytes and then fully requalified. Mixed, modified, unknown or merely similar
bundles fail closed. An instance `version` attribute and `xsi:schemaLocation` never select authority.
