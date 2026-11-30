## MODIFIED Requirements

### Requirement: User-facing changelog format

The changelog SHALL start with `# Changelog` and a link to GitHub Releases.
Under `## YYYY-MM`, pending entries SHALL use
`- **Title (YYYY-MM-DD/⏳)**: Body` and released entries SHALL use a dated
`### X.Y.Z (YYYY-MM-DD)` subsection with a summary. The manifest SHALL select
English and enable release stamping.

#### Scenario: Prepare a dated release section

- **WHEN** a maintainer prepares version X.Y.Z for release
- **THEN** the maintainer adds the dated subsection and its summary under the
  release month
- **AND** the pinned release tool moves eligible pending items into the subsection
  and replaces their pending marks with links to the matching GitHub Release

#### Scenario: Carry pending items from an earlier month

- **WHEN** pending entries are in the month before the dated release subsection
- **THEN** their completion dates and descriptions remain intact after stamping
- **AND** their version links point to the new release

#### Scenario: Migrate a historical subsection

- **WHEN** an existing release is moved into its month
- **THEN** its summary, item titles, dates, and descriptions are retained
- **AND** categories such as Fix, Feature, or Maintenance stay in the body
- **AND** each item links to the matching GitHub Release when present, or uses
  the bare version when the historical tag has no GitHub Release

### Requirement: Deterministic release-note extraction

`scripts/extract-release-notes.sh <version> [changelog]` SHALL default to
`CHANGELOG.md` and write the requested dated version section to standard output.
The output SHALL include the dated heading and body for the requested monthly
or legacy section, trimming surrounding blank lines. The extractor SHALL
fail when the section is missing, ambiguous, or malformed.

#### Scenario: Extract one section among adjacent versions

- **WHEN** the requested version has a valid dated heading followed by another
  heading at the same version level or a new month
- **THEN** output contains the requested heading, summary, and bullets only
- **AND** output excludes surrounding blank lines and the following section

#### Scenario: Render the body of a monthly subsection

- **WHEN** the requested subsection contains stamped items and fenced examples
- **THEN** extraction stops at the next `### ` or `## ` outside a fence
- **AND** it preserves the summary, supplements, item bodies, and fenced examples
- **AND** removes dates and stamps from monthly entry titles
- **AND** a pending stamp or mismatched version link causes extraction to fail

#### Scenario: Read a historical heading

- **WHEN** the section uses the historical `## X.Y.Z (YYYY-MM-DD)` form
- **THEN** it is read through to the next `## ` heading or end of file

#### Scenario: Extract the final section from an alternate changelog

- **WHEN** an explicit changelog path contains the requested version as its last section
- **THEN** the extractor reads that file and includes content through end of file,
  trimming trailing blank lines

#### Scenario: Reject missing release notes

- **WHEN** the requested version is absent, including a month with only pending items
- **THEN** extraction exits nonzero instead of substituting another section

#### Scenario: Reject a malformed dated heading

- **WHEN** the requested version heading lacks a date in the `YYYY-MM-DD` format
- **THEN** extraction exits nonzero

### Requirement: Human-triggered release publication

Publication SHALL begin with a human-pushed version tag. The release workflow
SHALL verify versions, build checked artifacts, and publish a GitHub Release.

#### Scenario: Enforce the release workflow contract

- **WHEN** the release workflow processes a human-pushed `v*` tag
- **THEN** it follows these packaging, permission, and publication rules:

The release workflow SHALL run on a human-pushed `v*` tag, verify version
consistency through `.config/develop-tools/resolve` and create a GitHub Release titled
`vX.Y.Z`. The published body SHALL use a nonempty annotated tag message,
with the dated extractor output as fallback for an empty annotation or
a lightweight tag. It SHALL attach Linux and macOS
archives named `herdr-lineup-<tag>-<os>-<arch>.tar.gz` and `SHA256SUMS.txt`
covering those archives. Each archive SHALL contain `herdr-lineup`, `LICENSE`,
`NOTICE.md`, `THIRD-PARTY-LICENSES.md`, and `README.md` at its root and preserve
executable permission. The release build SHALL check that the third-party
license file matches the locked binary dependencies before packaging.
The OS and architecture SHALL come from the actual runner via `uname`, with
`Linux` mapped to `linux`, `Darwin` to `macos`, and Linux `aarch64` to `arm64`.
Only `x86_64` and `arm64` on those platforms SHALL be accepted; other combinations
SHALL fail packaging. Build jobs SHALL have only `contents: read`; only the
publish job SHALL receive `contents: write`. The workflow SHALL NOT create or
push tags itself or publish to a marketplace. Failed extraction SHALL prevent
Release creation.

#### Scenario: Publish a prepared release

- **WHEN** a human pushes vX.Y.Z with matching manifest and lockfile versions
  and a valid dated changelog section
- **THEN** the workflow builds both platform binaries and creates the Release
  with title vX.Y.Z, the annotated tag body or dated fallback notes, platform/architecture archives,
  and archive checksum attachments

#### Scenario: Package the runner architecture

- **WHEN** a build runs on Linux x86_64 or macOS arm64
- **THEN** the archive suffix is `linux-x86_64.tar.gz` or `macos-arm64.tar.gz`
  respectively, and the archive includes the binary, project license, notice,
  binary dependency licenses, and README
- **AND** an unsupported OS/architecture combination fails before artifact upload

#### Scenario: Prevent publication without a matching section

- **WHEN** release-note extraction fails for the pushed tag's version
- **THEN** the workflow fails before creating the GitHub Release

### Requirement: Maintainer preflight and automated checks

A maintainer SHALL invoke the pinned tool to prepare the local release commit
and annotated tag. Before pushing that tag, they SHALL verify its date and commit,
confirm the exact commit's successful main push CI and platform preflight,
and compare the note preview to the annotation. CI SHALL test extraction
and tag validation.

#### Scenario: Prepare a release before tagging

- **WHEN** the maintainer prepares a release
- **THEN** the guide and CI follow these preflight and extraction rules:

The release guide SHALL use numbered bold Steps, Version numbering, and
Supported versions sections. It SHALL document version and lockfile alignment,
dated changelog preparation, both preflight scripts, development checks,
reviewed integration, human-owned publication, and release verification. Before
pushing the tag, the maintainer SHALL confirm that the dated heading matches
the tag's creation day and land any date correction first. The guide SHALL explain that
the macOS executable is not Developer ID signed or notarized, browser downloads
receive quarantine metadata, plugin installation builds from a checkout, and
archive executables serve PATH-based uses such as statusLine rather than
standalone plugin installation. CI SHALL
exercise both heading formats, missing versions, pending-only input, malformed
dates, adjacent sections, and surrounding blank lines. CI SHALL exercise tag
validation for a monthly subsection and keep the legacy format fixture.

#### Scenario: Preview the publication body before tagging

- **WHEN** a maintainer follows the guide to prepare X.Y.Z
- **THEN** they run `.config/develop-tools/resolve ci check-release-version` and
  `scripts/extract-release-notes.sh X.Y.Z` on the generated version commit
- **AND** the preview uses the same extraction contract as the publishing fallback
