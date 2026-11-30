# Changelog

Full release notes with details on each version: [GitHub Releases](https://github.com/fujimogn/herdr-lineup/releases)

> Earlier development before the first release is recorded in git history.

## 2026-12

- **Repository housekeeping (2026-12-01/⏳)**: Maintenance: remove retired code-index references from current release documentation and keep generated indexes ignored.

## 2026-11

- **Dependencies (2026-11-29/⏳)**: Maintenance: update cc to 1.12.0 and find-msvc-tools to 0.1.16.
- **Dependencies (2026-11-26/⏳)**: Maintenance: update locked Rust crates within the existing Cargo requirements, including clap, toml, toml_edit, zstd, bytes, cc, hashbrown, pin-project-lite, and zeroize. Refresh the CI action and OpenSpec pins and regenerate the binary dependency license notices.

### 0.3.8 (2026-11-18)

Lineup reduces filesystem checks when reading unchanged Kimi session state.

- **Kimi local reads (2026-11-18/[v0.3.8](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.8))**: Maintenance: reuse verified session bindings with fewer filesystem metadata checks.

### 0.3.7 (2026-11-18)

Lineup keeps verified sidebar headings visible during Git stalls, reduces idle daemon wakeups, and expands foreground startup error coverage.

- **Sidebar headings (2026-11-18/[v0.3.7](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.7))**: Fix: retain the last verified display for up to 120 seconds during interrupted Git reads and prioritize heading checks by their verification cutoff.
- **Foreground startup tests (2026-11-18/[v0.3.7](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.7))**: Maintenance: check the exit status and stderr when the foreground wrapper rejects a relative socket or state path.
- **Daemon idle wakeups (2026-11-18/[v0.3.7](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.7))**: Maintenance: replace the control worker's 100 ms poll with an explicit shutdown wakeup on Linux and macOS. On Linux, supported socket paths use inotify to wait for changes. macOS and Linux paths without a usable watch keep the 100 ms endpoint check.

### 0.3.6 (2026-11-18)

Lineup makes daemon and quota test coverage more reliable and refreshes development tools and compatible Rust dependencies.

- **Codex header tests (2026-11-18/[v0.3.6](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.6))**: Fix: remove the wall-clock budget from the rollout header limit test, which could time out on a heavily loaded machine. Deadline behavior keeps its own tests.
- **Foreground startup tests (2026-11-18/[v0.3.6](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.6))**: Maintenance: add isolated coverage for private runtime directory setup failures caused by a regular-file root or a symlink root, checking the returned error on stderr and the nonzero exit status before the daemon starts.
- **Kimi wiring tests (2026-11-18/[v0.3.6](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.6))**: Maintenance: normalize accepted TCP fixture sockets to blocking mode for macOS and add deterministic regression coverage. The historical v0.3.2 failure point remains unconfirmed, and macOS runtime behavior after the fix remains unverified.
- **Dependencies (2026-11-18/[v0.3.6](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.6))**: Maintenance: update Rust dependencies to their latest compatible versions, including clap 4.6.8 and its lockfile entries, and refresh the locked dependency license notices.
- **OpenSpec CLI (2026-11-18/[v0.3.6](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.6))**: Maintenance: pins version 2.1.0 in `.config/mise.toml`, so `openspec validate` no longer depends on a global install.

### 0.3.5 (2026-11-13)

Lineup clarifies downgrade compatibility and expands isolated daemon startup and restart coverage.

- **Downgrade guidance (2026-11-13/[v0.3.5](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.5))**: Fix: explains that sequence-window reservations write `endpoint` rows even on the first normal publication. Linux checks confirmed that 0.1.0 rejects this checkpoint, 0.3.3 reads it, and returning to 0.3.4 restores publication with the checkpoint intact; preserve it rather than deleting reserved sequence numbers.
- **Tests (2026-11-13/[v0.3.5](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.5))**: Maintenance: adds isolated coverage for detached daemon restarts loading changed provider settings and clearing disabled provider metadata above the previous reserved sequence window, and for the foreground startup wrapper's lock handling, publication, runtime directory, and error logging. The daemon test peer also handles empty requests from exiting fixture daemons.

### 0.3.4 (2026-11-13)

Lineup moves to Rust 1.100.0 and refreshes locked dependencies.

- **Rust toolchain (2026-11-13/[v0.3.4](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.4))**: Maintenance: raises the pinned toolchain to 1.100.0 and the minimum supported Rust version to 1.100.
- **Dependencies (2026-11-13/[v0.3.4](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.4))**: Maintenance: update errno to 0.3.15, rustls-pki-types to 1.16.0, rustls-webpki to 0.103.17, ureq to 3.5.2, webpki-roots to 1.0.12, zstd to 0.14.4, zstd-safe to 8.3.0, and zstd-sys to 2.1.3+zstd.1.5.7 within the existing Cargo requirements, and regenerate the binary dependency license notices including the new zstd-sys BSD-2-Clause terms.

### 0.3.3 (2026-11-09)

Lineup restores the Grok weekly quota, makes Git headings and stop more reliable, and refreshes locked dependencies.

- **Grok weekly quota (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Fix: recognizes the `USAGE_PERIOD_TYPE_WEEKLY` billing period, so the weekly value is shown instead of `—`. Similar names such as `NON_WEEKLY` and `BIWEEKLY` remain unavailable.
- **Git heading (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Fix: keeps publishing when Git observation threads temporarily cannot be created: repositories that could not start are left unattempted for that cycle, and every started observation is still joined.
- **Git heading cache (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Fix: scopes invalidation per repository, so a repository without `origin/main` no longer suppresses another repository's cache update in the same parallel batch. A rejected working directory still invalidates all repositories.
- **Stop (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Fix: no longer reports a timeout when the daemon exits during the final wait, and lifecycle lock retries sleep no longer than the time left on the shared deadline.
- **Dependencies (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Maintenance: refresh locked crates within the existing Cargo requirements, including cc 1.11.1, itoa 1.0.19, serde_spanned 1.1.3, syn 3.0.10, toml 1.2.1, toml_datetime 1.1.3, toml_edit 0.25.19, and winnow 1.0.5, and regenerate the binary dependency license notices.
- **Tests (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Maintenance: makes the fast-pane publication ordering test deterministic and confirms it reaches the slow reader, reports the Kimi wiring child's status and output on failure and timeout, and adds synthetic coverage for detached ensure and publisher restart.
- **Repository history (2026-11-09/[v0.3.3](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.3))**: Maintenance: was rewritten on 2026-11-09 to translate commit messages into English. Commit hashes from 2026-10-19 onward and the `v0.2.0` through `v0.3.2` tags changed, while the file contents of every commit and the published release assets did not. Existing clones must fetch and reset to the new history.

### 0.3.2 (2026-11-04)

Lineup tightens shutdown and Kimi session association, observes repository headings concurrently, and reduces periodic sidebar work.

- **Stop (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Fix: shares one five-second absolute deadline across the lifecycle lock, control handshake, and process-exit wait, and sends no shutdown request after that deadline.
- **Kimi context (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Fix: makes association unavailable when a same-ID state candidate cannot be read, while preserving a readable match when unreadable candidates have unrelated IDs.
- **Git heading (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Maintenance: observes up to four distinct working directories concurrently within the shared deadline, preserving native safety checks, fair attempt order, and the original fallback age. Each observation still runs three Git children.
- **Sidebar refresh (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Maintenance: increases the default interval from 5 s to 10 s and the corresponding token TTL from 15 s to 30 s, reducing periodic local reads and metadata renewals at the cost of slower sidebar updates. Explicit user settings and account-query client intervals are unchanged.
- **Dependencies (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Maintenance: refresh locked crates within the existing Cargo requirements, including cc 1.11.0, rustix 1.1.6, log 0.4.35, toml 1.2.0, toml_edit 0.25.18, toml_writer 1.2.0, ureq 3.5.1, and ureq-proto 0.7.1, and regenerate the binary dependency license notices.
- **Internal (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Maintenance: moves bounded reader execution and diagnostics into private modules without changing behavior.
- **Tests (2026-11-04/[v0.3.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.2))**: Maintenance: makes reader-budget and post-admission deadline fixtures deterministic without changing production deadlines, and adds synthetic sequence-window ownership handover, competing-writer no-op, and explicit config reload fixtures with documented verification limits.

## 2026-10

### 0.3.1 (2026-10-24)

Lineup adds publisher runtime budgets and reader diagnostics, strengthens local reads and font recovery, and updates release tooling and locked dependencies.

- **Font test fixtures (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: resolve a caller-selected temporary parent before creating fixture roots, so private planning, journal checks, and injected paths agree under aliases such as macOS `/var`. Production symlink guards and font actions are unchanged.
- **Kimi weekly quota (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: adds end-to-end wiring tests and shares reset and retention helpers across providers while removing the unused `WeeklyWorker` sample cache. Credential-change handling remains provider-specific and is covered by the Kimi wiring tests.
- **Font apply (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: compares planned original bytes before each write and refuses observed external edits. After the `pending` journal is written, a later failure leaves earlier writes, any partially written font, and the journal for manual recovery; it does not automatically delete or roll back files. An external edit between a check and a rename or unlink can still race the action.
- **Kimi local reads (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: open session directories and files with close-on-exec, so child processes do not inherit those descriptors.
- **Kimi weekly quota (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: keeps the last weekly value until its expiry when the credential file cannot be checked because of a transient I/O or permission error; a confirmed missing or changed file still clears it.
- **Grok weekly quota (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: accepts only the confirmed period names `WEEKLY` and `BILLING_PERIOD_TYPE_WEEKLY`; other names such as `NON_WEEKLY` or `BIWEEKLY` stay unavailable. After an observed credential switch, the previous account's weekly value is cleared and cannot be published again.
- **Doctor (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: marks a statusLine count that reached the 1,024-entry scan limit as counted in scanned entries, and reports `scan incomplete` instead of a partial count when the directory read fails.
- **Doctor (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Feature: reports total and per-stage duration histograms, report/checkpoint counts, refresh outcomes and separate deadline deferrals. Live best-effort reader diagnostics are connected for all five local worker providers; unavailable data is distinct from zero, and Hermes has no bounded worker. `last refresh ... ms after startup` remains uptime.
- **Publisher (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Feature: reserves sequence numbers per endpoint in windows and syncs the checkpoint once per window instead of before every report. If a checkpoint write may have been left incomplete, the daemon stops publishing until it is restarted, so a number that may have reached Herdr is never reused.
- **Publisher runtime (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Feature: connects the default 7 s cooperative refresh envelope, shared socket deadlines, fair Git/send queues and finite 30 s heading fallback. Synchronous OS work can overrun the envelope; deferred renewals may expire. The 5 s refresh default is unchanged.
- **Repository headings and reader discovery (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: now use the publisher-owned Git cache and one shared discovery cycle per refresh. A Git cache hit still runs three children; no speed improvement is measured. Codex keeps a combined 4,096-entry cap with cumulative fallback accounting. Agy occupant generation remains an unresolved separate Herdr host task.
- **Codex and Kimi fingerprint cache (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Feature: is shared in one implementation, reducing duplicate cache code while preserving duplicate and symlink rejection and the 4,096-entry traversal boundary. Updating an existing entry no longer empties a full cache, and a new entry evicts only the oldest one.
- **CI (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: runs light checks on pushes to `develop` and on pull requests: Actionlint, gitleaks, formatting, Clippy, and `cargo test` (unit, integration, and doc tests). Pushes to `main` and `v*` tags keep the full checks, including the release build, binary-license check, CLI help, version and release-note gates, and the dependency audit.
- **Release tooling (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: pins develop-tools to 0.6.2, takes release notes from a nonempty annotated tag message and otherwise from the dated changelog section, and runs the release version check from the pre-push hook on a tag-only push.
- **Release gate (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: reports rate limits, authentication failures, missing resources, server errors, and connection failures from the GitHub API as separate messages without printing response bodies.
- **Dependencies (2026-10-24/[v0.3.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.3.1))**: Fix: refresh nine locked crates, including ureq 3.5.0 and webpki-roots 1.0.11, for the pinned Rust 1.99.1 toolchain.

### 0.3.0 (2026-10-24)

The immutable 0.3.0 tag remains, but its macOS font fixture tests failed and no GitHub Release was published. Version 0.3.1 includes its changes, listed above.

### 0.2.2 (2026-10-21)

The 0.2.1 tag was pushed without a GitHub Release because its changelog section was undated; 0.2.2 carries the same changes.

- **CI (2026-10-21/[v0.2.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.2))**: Maintenance: runs on Linux only; a platform check workflow builds and tests on Linux and macOS before a release.
- **Dependencies (2026-10-21/[v0.2.2](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.2))**: Security: update rustls-webpki to 0.103.16 and webpki-roots to 1.0.10 for RUSTSEC-2026-0381 and 0382.

### 0.2.0 (2026-10-19)

Lineup adds opt-in Kimi weekly quota, strengthens daemon recovery, and removes redundant work from local usage reads and sidebar updates.

- **Kimi weekly quota (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Feature: adds a separate, default-off managed account query, shared across Kimi panes with bounded request and cache expiry; doctor records fixed result categories including expired credentials. Its live response shape was verified; the Kimi CLI access token lasts 15 minutes, so weekly quota becomes unavailable after the CLI closes and its token expires.
- **Daemon recovery (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Fix: retries transient reconnect and transport-ping failures without dropping the publisher; it exits if the socket stays missing beyond the token TTL and waits for a replaced endpoint owner before starting another publisher.
- **Daemon stop (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Fix: preserves the metadata clear when shutdown races with control-worker completion.
- **Grok context and quota (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Fix: accepts a valid context observation changed during discovery, and refuses blocking FIFO or other non-regular credential files while retaining final-symlink support.
- **Kimi opt-out (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Fix: avoids credential metadata reads when weekly quota is disabled and keeps the isolated harness inside its fixture home.
- **Codex context (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Fix: rejects array-shaped token records instead of treating them as valid usage.
- **Repository headings (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Fix: preserve common-directory paths containing newlines.
- **Daemon idle work (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Maintenance: reduces wakeups through poll-based control listening and longer main-loop waits.
- **StatusLine (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Maintenance: removes unnecessary fsyncs before the chained display command while retaining atomic record replacement.
- **Repository headings (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Maintenance: poll Git children instead of repeatedly sleeping, combine repository checks, and reuse results for the same cwd within each refresh cycle.
- **Local usage readers (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Maintenance: cache Kimi state and model metadata and parse Codex and Kimi session tails with typed records, reducing repeated file work while keeping malformed completed records unavailable.
- **Toolchain (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Maintenance: is pinned to Rust 1.99.1.
- **Dependencies (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Security: update rustls to 0.23.46 for RUSTSEC-2026-0346 to 0349.
- **Release workflow (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Maintenance: pins actions to commit SHAs, verifies before build that release tags point to successful main CI commits and match changelog dates, and does not fail on reruns for existing tags.
- **Security policy (2026-10-19/[v0.2.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.2.0))**: Security: adds a supported versions section to SECURITY.md, clarifying that only the latest release receives security fixes.

### 0.1.1 (2026-10-14)

Lineup reads Kimi context from the matching local session, keeps stop and doctor inside their existing limits, and ships dependency licenses with release archives.

- **Kimi context (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Feature: reads context from one matching regular, nonsymlinked local session's completed turn, and stays unavailable when that session is missing, duplicated, unreadable, or still in progress. A completed turn does not expire by age, including while the pane is idle, and weekly quota stays unavailable with no network I/O.
- **Installation (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Feature: uses `herdr plugin install fujimogn/herdr-lineup` from the public repository. Herdr previews the source and command, registers Lineup only after the build succeeds, and replaces that checkout on a later install; `--ref` pins a release tag, a local link blocks install until removed, and the marketplace is unreviewed.
- **Daemon stop (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: still waits for the accepted daemon to exit without signaling it, and still fails after five seconds if that process is alive. A stalled usage read is not killed, but the following metadata clear still fits in that five-second deadline, and stop still does not join a pending Grok HTTP request.
- **Doctor (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: reports `daemon is starting; the first refresh has not completed yet` when no refresh has finished, separately from an unhealthy refresh. Capacity skips do not by themselves fail doctor; a real refresh failure still exits nonzero, and an overlong socket path is rejected before connect with its byte length and the platform maximum.
- **Context (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: drops the previous local context when directory discovery passes 4,096 entries, unlike a read timeout, which keeps it; exactly 4,096 entries still succeeds. Without the proven session binding, that pane does not receive the Codex account-quota overlay, and Grok's shared weekly value is applied when network access is enabled.
- **Grok quota (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: keeps a weekly percentage that has no reset time visible, without a countdown, for a bounded time after the last successful query. A later transient failure clears a value with no reset, a value with a known future reset is still kept until that reset, and monthly periods stay unavailable.
- **Publisher (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: keeps each endpoint's highest reserved sequence when removing checkpoint rows for absent resources, so a reused id gets a newer sequence across restarts. If returning to 0.1.0 fails refresh because it cannot read an endpoint floor in `sequences.json`, keep the checkpoint and reinstall 0.1.1: deleting it restarts sequence numbers at 1 and can leave Herdr rejecting older updates until they surpass the previous high-water mark.
- **Font setup (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: can be retried after a terminal write had started, and lists changed paths. Conflicts and symlinks leave bytes unchanged; uninstall removes only recorded byte-identical blocks and a font Lineup installed, still succeeds if nothing managed remains, and drops a stale ownership entry only when the whole block was removed by hand.
- **StatusLine (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: runs `--then` with the fixed shell `/bin/sh -c`, so an entry on `PATH` cannot choose the shell. The chained command still receives the original stdin bytes unchanged, and its stdout and exit status are what that command itself returns.
- **Daemon logs (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: record one UTC timestamp and fixed `event` and `reason` categories per line, never error text, paths, credentials, or conversation data. Past 1 MiB the log is renamed to one previous generation, and Git children for repository headings keep a reduced environment and Git safety settings without fetching or contacting a remote.
- **Release distribution (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: adds `THIRD-PARTY-LICENSES.md` to each `herdr-lineup-<tag>-<os>-<arch>.tar.gz` beside the binary, `LICENSE`, `NOTICE.md`, and `README.md`. The release build and CI check that file against the locked binary dependency sources before packaging, and the archives are still not standalone plugin installations.
- **Dependencies (2026-10-14/[v0.1.1](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.1))**: Fix: replace the `fs2` file lock with the standard library lock. The session lock remains an advisory lock released when the last shared open-file description closes, and lifecycle commands do not unlock the daemon's inherited descriptor.

### 0.1.0 (2026-10-13)

Lineup brings agent status, session-bound usage, and repository headings to the Herdr sidebar with opt-in setup and reliable background refresh.

- **Agent rows (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: show vendor logos and state dots for Claude, Codex, Grok, Antigravity, Kimi, and Hermes, with context usage, weekly remaining quota, and reset countdowns when available.
- **Local usage (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: reads Codex and Grok context from the pane's exact native session; Claude and Antigravity provide context and weekly remaining through opt-in statusLine observations, while Kimi and Hermes usage stays unavailable.
- **Codex context (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: matches the UI's 12,000-token baseline and keeps the last bound observation through incomplete updates. Large uncompressed rollout files still show context when a recent usage sample is present in their bounded tail.
- **Row alignment (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: aligns unavailable context with two-digit percentages under narrow-ambiguous rendering, keeps full `100%` context visible, and pads weekly percentages to at least two digits. Opt-in `non_first_pane_logo_indent` aligns later agent logos beneath repository headings with 0–16 columns of padding.
- **StatusLine integration (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: records Claude and Antigravity usage without printing a status line or storing conversation text; `--then` preserves an existing command's input, output, and exit status even when usage capture fails.
- **Account quota (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: adds opt-in Codex and Grok weekly queries with `allow_network = true`; refresh continues independently of network requests, and local context still updates with network access disabled. Codex quota requires an exact session verified in the daemon's home; Codex and Grok retain weekly values with known reset times through transient query failures until reset, while authentication failures and explicit Codex account errors clear them; Grok shares its configured account quota across Grok panes and supports weekly periods and environment proxies.
- **Quota diagnostics (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: let `doctor` explain the last weekly query result without exposing secrets, including missing, malformed, ambiguous, or unreadable Grok authentication and HTTP failures.
- **Repository headings (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: show the repository name and latest local `origin/main` commit time without fetching, at workspace level and on the first pane. Headings follow pane reordering, clear when the repository becomes unavailable, and retain the last value when a read is interrupted in an unchanged workspace; Git queries for one heading share a one-second deadline, disable pagers, filesystem monitors, lazy fetch, and remote protocols, and do not run aliases, hooks, credential helpers, or remote commands.
- **Background refresh (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: keeps rows visible through slow reads, renews unchanged rows, and restores missing metadata without letting older updates overwrite newer ones across restarts. Stalled usage reads retain the previous valid observation for the same pane and source, late results are discarded, and required context text takes priority when Herdr's stored-key limit is reached.
- **Daemon controls (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: provide `ensure`, `daemon`, `stop`, and read-only `doctor`, with one publisher per Herdr session even during overlapping starts and stops. Startup and workspace focus recover the publisher, controls stay responsive during refresh, settings are bounded, and `doctor` shows the absolute state directory, bounded statusLine record count, and age of the latest record; state lives outside the managed plugin checkout.
- **Safe shutdown (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: makes `stop` wait for the accepted daemon to exit without signaling it and fail after five seconds if it is still alive, leaving the Herdr server running. Shutdown ends quota scheduling, cancels Git and Codex query processes, and does not wait for pending Grok HTTP requests.
- **Compatibility (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: supports Linux and macOS with Herdr 0.9.3 or later, with bounded socket waits and connections that handle Herdr closing each response.
- **Sidebar setup (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: adds explicit `configure` and `unconfigure` actions that serialize edits, back up configuration, preserve unrelated settings, and remove only an unmodified plugin-managed block; startup never edits the user's sidebar.
- **Icon setup (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: bundles the HerdrAgentIconsMax icon font with explicit, opt-in install and uninstall commands and `logo_mode` settings; text labels remain available and automatic mode uses them until terminal glyph support is known.
- **Development and releases (2026-10-13/[v0.1.0](https://github.com/fujimogn/herdr-lineup/releases/tag/v0.1.0))**: Feature: provide Linux and macOS build checks, weekly dependency audits, and version-checked tag releases with dated, previewable notes; missing or empty version notes stop Release creation. Release archives named `herdr-lineup-<tag>-<os>-<arch>.tar.gz` contain the binary, `LICENSE`, `NOTICE.md`, and `README.md`, with SHA-256 checksums; an isolated harness verifies Linux metadata publication without touching the user's Herdr session, authenticated panes need provider credentials, and public plugin installation remains planned.
