# Use monthly sections for the release changelog

## Why

The changelog must share the island's month-based format while keeping each
herdr-lineup release's dated subsection, summary, and historical notes.

## What changes

- Set the English changelog stamp in the repository manifest.
- Move pending entries into a dated version subsection when the pinned release
  tool prepares the local release commit and annotated tag.
- Read monthly and historical version sections through the local extractor.
- Keep publication gated on the reviewed commit, main CI, platform preflight,
  matching tag date, and a human push.

## Capabilities

### Modified Capabilities

- `release-notes`: Define the monthly changelog, note extraction, and local tag
  preparation for human-triggered publication.

## Impact

The changelog, release manifest, extraction scripts, release workflow, CI,
and maintainer guide change together.
