# Changelog

Notable changes to kopusha. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

While the version is `0.x`, minor bumps may carry breaking changes to
the HTTP API, the `parsers.d/` rule schema, and the module contract.
The file formats kopusha *reads* are not affected by that caveat —
those are external and stable.

## [Unreleased]

### Security

- **Build toolchain Go 1.26.10 → 1.26.12.** Fixes stdlib advisories
  govulncheck flags as reachable on 1.26.10: GO-2026-6859 (net/http
  MaxBytesReader race), GO-2026-7049 (HTTPS proxy HTTP/2 connection
  pooling), GO-2026-7051 (IDNA CPU use) and GO-2026-7052 (ReverseProxy
  trailers); also GO-2026-7037 and GO-2026-7039 (mime/multipart,
  imported but not reached). The `go` floor stays at 1.26.6.
- **Frontend: `cross-spawn` pinned to ^7.1.2 via npm `overrides`.**
  `@hey-api/shared` 0.5.0 (via `@hey-api/openapi-ts`) pins 7.0.6, which
  is affected by GHSA-ghv9-86vm-4v8m, GHSA-m6qr-m48x-3xhh and
  GHSA-w3gc-668g-rf8f (command and argument injection, Windows only).
  Dev dependency used by API code generation; not in the shipped bundle.
- **Frontend: Vite 8.3.5 → 8.4.6.** Fixes GHSA-p4f5-76q4-ffq7 (remote
  code execution via a network-exposed dev server, 8.3.0 – 8.3.6). Dev
  server only; the shipped bundle is not affected.
- **Frontend: `semver` pinned to ^7.8.6 via npm `overrides`.** Fixes
  GHSA-rfgr-cjwv-66j6 (ReDoS in range parsing) in the copy pulled in by
  `@hey-api/shared` 0.5.0. Dev dependency only.

### Changed

- **YAML library: `gopkg.in/yaml.v3` → `go.yaml.in/yaml/v3` v3.0.6.**
  The old repository is archived upstream; `go.yaml.in/yaml/v3` is the
  maintained successor with the same API. Used by the `parsers.d/` rule
  loader.
- **DuckDB 2.0 → 2.0.1** (`duckdb-go/v2` v2.20001.0, bindings and
  `libduckdb/*` v0.20001.0). Same linked archive set; the bundled
  third-party list is unchanged.
- **EVTX parser refreshed.** `www.velocidex.com/golang/evtx` v0.2.0
  (2021) → latest upstream commit (2026-12-22), and
  `Velocidex/ordereddict` to its 2026-11-26 commit.
- **Frontend dependencies bumped.** Radix dialog 1.3.6 and popover
  1.4.1, TanStack Query 5.108.9, `@vitejs/plugin-react` 6.4.0,
  Playwright 1.66.1, `@types/react` 19.3.4. SBOM and third-party notices
  regenerated.
- **Minimum Node for building is now 24**, up from 22.12. Node 22
  reaches end of life on 30 April 2027; CI already used Node 24.

## [0.4.0] — 2026-10-29

DuckDB 2.0 engine, with timestamps pinned to UTC and runtime extension
downloads turned off.

### Changed

- **DuckDB 1.5.5 → 2.0** (`duckdb-go/v2` v2.20000.0). Prebuilt libraries
  now come from `go.duckdb.org/libduckdb/*`. Binary grows from about
  67 MB to 85 MB (linux-amd64).
- **Dependencies bumped.** Build toolchain Go 1.26.8 → 1.26.10;
  `apache/arrow-go` 18.8.0, `klauspost/compress` 1.20.3,
  `golang.org/x/*` refreshed. Frontend: React 19.3.1, Radix dialog and
  popover 1.3.1, TanStack Query 5.105.0, Vite 8.3.5, Playwright 1.64.1.
  SBOM and third-party notices regenerated.
- **Timestamps are pinned to UTC.** DuckDB 2.0 reads ISO strings with a
  zone suffix (`…Z`, `…+02:00`) as `TIMESTAMPTZ`, which renders and
  compares in the host's zone: on any non-UTC machine time filters
  missed rows, the histogram emptied and values gained an offset
  suffix. The engine now sets the session zone to UTC and converts such
  NDJSON columns back to `TIMESTAMP`, matching 1.5 behaviour. Parquet
  `TIMESTAMPTZ` columns now also render in UTC rather than host time.

### Security

- **No runtime extension downloads.** DuckDB 2.0 links an HTTP client
  and defaults to auto-installing missing extensions from
  `extensions.duckdb.org`. The engine now turns
  `autoinstall_known_extensions` and `autoload_known_extensions` off;
  every extension kopusha uses is statically linked.
- **Vite 8.3.5** clears the high-severity `npm audit` finding on 8.3.0–8.3.2
  (dev server only: GHSA-9jrq-w75r-8gcw, GHSA-rq7h-c2jc-7f22,
  GHSA-vfpm-58rq-9qcg, and the bundled `launch-editor` advisories).
  Not shipped in the binary.

## [0.3.12] — 2026-10-02

### Added

- **MCP endpoint for AI agents (#16, phase 1).** New `mcp` module at
  `POST /api/mcp` (MCP Streamable HTTP, JSON replies). Tools:
  `list_files`, `load_directory`, `list_formats`, `get_fields`,
  `field_samples`, `query`, `explain_detection`. Disabled by default;
  enable by renaming the shipped `kopusha_mcp.conf.example`. Loopback
  clients only (remote address, `Host` and `Origin` checked), optional
  bearer token, no export or other disk writes, zip archives refused.
  See [docs/MCP.md](docs/MCP.md). First module to ship, and the first
  real use of the module contract.
- **`kopusha mcp`: standard input/output for agents (#16, phase 2).**
  A thin bridge for MCP clients that only launch servers as
  subprocesses. It forwards newline-delimited JSON-RPC to the running
  viewer's `/api/mcp` and writes the replies back, starting no engine of
  its own. Port and token default to the `kopusha*.conf` files next to
  the binary. When the viewer is not running or the module is disabled,
  requests are answered with a JSON-RPC error saying so. See
  [docs/MCP.md](docs/MCP.md).

### Changed

- **Module contract:** `module.Deps` gains `Rules`, the `parsers.d`
  manager, so modules can reach the live ingest registry. Additive.

## [0.3.11] — 2026-10-02

Includes the 0.3.10 security fixes.

### Changed

- **Frontend moves to React 19 and Vite 8.** React 18.3 → 19.3,
  `@vitejs/plugin-react` 4 → 6, Vite 6 → 8, Playwright 1.63, and
  TanStack Query 5.104. React 18 no longer receives fixes, and Vite 6
  is two majors behind. No application code had to change: the entry
  point already used `createRoot`, and nothing relied on the APIs React
  19 removed. The full Playwright suite passes against the built
  binary. The bundled JavaScript grows from about 354 kB to 408 kB
  (113 kB to 126 kB gzipped).
  Building now needs **Node 22.12+**, which is Vite 8's floor.
  Supersedes Dependabot #6 and #30.
- **Release provenance uses `actions/attest-build-provenance` v4**, up
  from v2. The attestation format and the `gh attestation verify`
  command are unchanged.

## [0.3.10] — 2026-10-01

Security hotfix. Built from 0.3.9 with only the changes below; no
feature or UI change ships in this release.

### Security

- **Build toolchain moved to Go 1.26.8.** 1.26.5 carried six standard
  library advisories that govulncheck traces into kopusha's own code
  paths: GO-2026-6218 (`net/url`), GO-2026-6090 (`crypto/tls`),
  GO-2026-6089 and GO-2026-5026 (`net/http`), GO-2026-6088
  (`encoding/xml`, reached by the XML loader) and GO-2026-5972
  (`encoding/asn1`, reached on the `--cert`/`--key` path). All are
  fixed from 1.26.6.
- **Frontend build dependencies patched**: `nanoid` 3.3.19
  (GHSA-2v37-7h3g-55p8, high) and `js-yaml` 5.4.2
  (GHSA-r3ph-w7gj-g6xm, moderate), both pinned through `overrides`.
  Neither ships in the binary; both are build-time only.

### Changed

- **Minimum Go is now 1.26.6**, up from 1.25.6. Go 1.25 left upstream
  support when Go 1.27 shipped. **Minimum Node for building is now
  22**; Node 20 reached end of life in April 2026. CI already built on
  Node 24.

## [0.3.9] — 2026-08-05

### Changed

- **The shipped samples are down to three that parse, plus the one that
  does not.** `sample.ndjson`, `sample.parquet` and `xml-row-element.txt`
  all carry their own timestamps and land inside the same five minutes,
  so the histogram is a real distribution the moment they load instead
  of one tall bar and a tail. The table drops from 38 columns to 23 for
  the same reason — fewer unrelated schemas in the union.

  `unmatched.log` stays. It is not a format sample: it ships because it
  fails, and it is what the parse diagnosis and the rule builder open
  onto. It parses to nothing, so it cannot affect the timeline.

  The line and block samples are held back. The time-of-day ones take
  their date from the file's mtime, which is the problem 0.3.6 through
  0.3.8 kept circling; the rest were in the set largely to fill the
  format table. **No format loses support** — every `parsers.d/` rule
  still ships in every install, the fixtures and the REQ-DT matrix are
  unchanged, and your own logs in those shapes parse exactly as before.

  How time-of-day logs should sit on a timeline beside dated ones is
  left open on purpose. It is a question about real data, and it is
  better answered when someone hits it with real data than guessed at
  against a fixture.

  `build.sh` now names the samples it copies instead of excluding what
  it does not want, so the shipped set is a decision rather than a
  residue.

## [0.3.8] — 2026-08-05

### Changed

- **The time-of-day sample is no longer shipped, and the sample timeline
  no longer depends on the filesystem.** That format carries `HH:MM:SS`
  and no date, so its rule takes the day from the file's own mtime. Two
  releases went into making that mtime survive — pinning it in
  `build.sh`, then re-pinning it in the release job after
  `upload-artifact` discarded it — and it worked, but it was the wrong
  thing to make work. The sample's position on the timeline was a
  property of how the file had been copied, not of the file. A plain
  `cp`, a re-save, or an extractor that ignores timestamps would still
  have sent those rows to today while the rest stayed in 2024.

  It is excluded from the shipped samples now, alongside the EVTX
  capture and for a comparable reason: both are formats whose sample
  cannot stand on its own. The format is still supported, still has its
  `parsers.d/` rule in every install, and is still covered by the test
  fixtures and the REQ-DT matrix — only the demo copy is gone.

  With it goes the mtime pinning in `build.sh` and the release workflow,
  which existed for that one file. The updater still restores the
  timestamps an archive recorded, because updating and unzipping should
  produce the same result whatever the folder contains.

  Samples now span **1 hour 5 minutes**, and stamping every one of them
  with today's date leaves that unchanged.

## [0.3.7] — 2026-08-05

### Fixed

- **0.3.6 did not actually fix the sample timeline; this does.** The
  monotonic-clock half worked, but the pinned sample mtimes never
  reached the release. `upload-artifact` does not preserve modification
  times — the workflow already knew it drops the executable bit and
  restores that by hand — so the samples arrived stamped with whenever
  the release job downloaded them, and the time-of-day sample went on
  dating itself from there.

  Measured against the published 0.3.6 archive: 870 days end to end. The
  release job now re-pins the sample mtimes after downloading the build
  artifacts and before zipping, reading the date from `build.sh` so
  there is one source of truth.

  Verified against the published archive this time rather than the local
  build, which is the check that would have caught it.

## [0.3.6] — 2026-08-05

### Fixed

- **The sample logs now sit inside one day.** Loading all of them gave a
  histogram spanning 2024 to 2026 — two bars with a two-and-a-half-year
  gulf between, which is the first thing "Try the samples" shows anyone.

  Two causes, both real:

  The fixture clock was not monotonic despite being named and documented
  as such. It computed `start + i × random()`, drawing a fresh random per
  row and multiplying by the row index, so a later row could land before
  an earlier one. For the dated formats that merely looked shuffled. For
  the time-of-day format it was worse: the adapter advances the date
  whenever the clock jumps back more than 12 hours, so a file meant to
  cross midnight once crossed it repeatedly and smeared 600 rows across
  five weeks. The clock now accumulates a jittered step per row, and that
  fixture still crosses midnight exactly once — the branch it exists to
  cover.

  Separately, the packaged samples carried the build date as their
  mtime, and the time-of-day format takes its day from exactly there.
  `build.sh` now pins the mtime to the day the sample data describes,
  which keeps the parser honest — the date still comes from the
  filesystem — while putting the rows where the rest of the samples are.

  The updater used to write samples with today's timestamp, which would
  have reintroduced the drift on every self-update; it now restores the
  timestamp the release archive recorded.

  All samples now span about 19 hours instead of 887 days.

## [0.3.5] — 2026-08-05

### Security

- **A crafted log file could execute arbitrary SQL.** When a filter or
  the Fields panel referenced a nested (struct) field, the engine built
  a `json_extract_string(col, '$.path')` expression with the path taken
  from a JSON key in the loaded file — and that path was placed into the
  SQL string literal without escaping. The column-name half had been
  quoted against exactly this since the beginning; the path half was
  missed.

  A key such as `ev'il` broke the query; weaponised, a key like
  `x') || (SELECT …) || json_extract_string("c", '$.x` rebalanced the
  quotes into a working subquery that DuckDB then ran with the process's
  filesystem access — so a file someone was asked to open could read or
  write other files once its struct field was filtered or profiled.

  The path is now escaped the same way every other value in the engine
  already was. As a side effect a legitimate struct key that happens to
  contain a quote resolves correctly instead of erroring. An audit of
  every other SQL string-literal interpolation in the engine found this
  was the only unescaped one; filter values, load and export paths, and
  time bounds were all already escaped.

  Found by a pentest of the ingest path, not a report. There is no
  evidence of use, and the tool is local and single-user by design, but
  a log file is exactly the untrusted input the parsers are built to
  handle, so this is worth an immediate release.

## [0.3.4] — 2026-08-05

### Added

- **"Try the samples" in the empty state.** The sample logs have shipped
  since 0.3.1 with nothing in the interface pointing at them. One click
  now loads every parseable one — a log per supported format, queried
  together as a single table, which is the thing this tool exists to do
  and the hardest thing to explain without data.

  `unmatched.log` is loaded too, and fails, on purpose. The report names
  it and says where to look: *"9 of 10 loaded. unmatched.log did not
  parse — open it with + Add to see the diagnosis, or build a rule for it
  under Parser rules."* A first run that ends with a failure explained is
  worth more than one that hides it.

  New `GET /api/samples`. A binary copied without its `samples/` folder
  reports none available and the button simply does not appear.

- **A controls reference, behind `?` or the header button.** Every
  control and every keyboard shortcut, in one static panel.

  Deliberately not a first-run tour. A coach-mark overlay has to know
  where things are, which couples it to a layout that moves — and this
  release cycle has already moved the header twice. It also teaches at
  the moment the user has least context, then never again. A reference
  one keystroke away can be opened when the question actually occurs.

  `?` is ignored while typing, so it stays usable in a filter value.

### Changed

- **Columns that carry values come first.** Unioning heterogeneous
  formats produces a wide, sparse table — the nine sample logs give 38
  columns — and in field order the first screen was empty cells
  belonging to whichever format sorts alphabetically first, with the
  message pushed out of sight.

  After the anchors (`@timestamp`, the sort field, level, message) the
  remaining columns are ordered by how much of them is filled in. The
  count comes from the rows already in hand rather than a scan of the
  table: it decides what to show first, and is not a statistic — the
  Fields panel is where exact population counts live. The order is held
  across pages, so reading is not interrupted by columns reshuffling.

  Anchor matching is now case-insensitive. A union routinely carries
  both `message` and `Message`, and only the lowercase one was found.

- The notice bar was inline-styled with a hardcoded colour and its own
  font size, which is how it escaped the 0.3.3 token sweep. It now uses
  the tokens like everything else.

## [0.3.3] — 2026-08-04

### Changed

- **The header is down to what it is for.** It carried a tab strip with a
  single option, styled as an active pill and centred like a title — a
  control with nothing to switch to. It now appears only when a module
  supplies a second tab, and the permanent tab is labelled `Parse`. The
  label it used to carry, `OBS Viewer`, was the last thing in the tree
  still holding the old name; the 0.3.0 rename matched `obs-viewer` and
  `obs_viewer` and never saw it.

- **Display preferences moved behind a settings button.** Timezone, time
  format and theme are set once and then left alone, so they were taking
  header room from things pressed constantly. They now live in a popover
  that closes on Escape or an outside click.

- **Hide null and Auto Apply moved into the query row.** Both change what
  the query returns, so they belong beside the filters rather than among
  the display preferences they used to sit with.

- **Copy link is gone.** The address bar already carries the full view —
  `writeState` has run on every change since 0.2.2 — so the button was a
  second way to do what selecting the URL does.

- **A type scale, instead of eight sizes.** Sizes ran 9, 10, 11, 12, 13,
  14, 15 and 32px with no system. Four tokens now cover the interface,
  and 9px and 10px are retired: they were carrying text people read, at
  contrast that could not support them.

### Fixed

- **Muted text now meets WCAG AA in both themes.** `--text-muted` scored
  3.79:1 on dark and **2.82:1 on light — an outright failure** — while
  carrying the histogram axis labels, the bar description and the status
  bar at 10–11px. It is now 5.97:1 and 5.20:1.

- **The light theme has visible structure.** Four near-identical greys
  (#EBEBEB, #F3F3F3, #F7F7F7, #FFFFFF) left panels indistinguishable at
  1.11:1. The app background is now 1.26:1 against panels, with borders
  darkened to match.

- **Per-file checkboxes announce which file they control.** They sat
  beside a `div` rather than a label, so a screen reader read only their
  state and every row sounded the same.

## [0.3.2] — 2026-08-04

### Fixed

- **Updating now brings `samples/` with it.** 0.3.1 added sample logs to
  the download, but the updater only knew about the binary and
  `parsers.d/` — so an install that updated from 0.3.0 got the new binary
  and no samples, and would have gone on missing every sample added
  later.

  Samples deliberately do *not* get the `parsers.d/` treatment. That
  policy exists because parser rules are configuration you are invited to
  edit, and losing an edit would lose real work. Samples are inert demo
  data that nobody hand-tunes, so carrying a second manifest to detect
  edits would be machinery bought for nothing. Shipped samples are simply
  written over.

  The folder is created when it is missing, which is the point: an
  install that came from a version predating `samples/` has none, and
  treating that absence as "you deleted it" would mean it never received
  any. The cost of that choice is that deleting the folder does not make
  it stay deleted — the update says so in its report.

  Anything in `samples/` that the release does not carry is left strictly
  alone, so it stays a folder you can keep your own files in.

## [0.3.1] — 2026-08-04

### Added

- **Sample logs in the download.** Every archive now carries a
  `samples/` folder — one synthetic log per supported format, the same
  fixtures the test suite runs against. A fresh install has something to
  open before anyone has to hand over a real log file, and the formats
  the tool exists to union are there to be loaded together.

  `samples/unmatched.log` is included precisely because it fails: it is
  what the "no rule matched" diagnosis and the rule builder open onto.

  The folder is inert — the binary never reads it and deleting it
  changes nothing — and it adds about 130 KB to an archive. Nothing in
  it came from a running system; the logs are generated by a seeded
  script and the addresses are RFC 5737 documentation ranges. The
  vendored EVTX fixture is the one thing not shipped, since it is
  third-party data rather than something this project generates.

## [0.3.0] — 2026-08-03

### Added

- **Update from inside the app.** When a newer release exists, the notice
  now offers to install it. Never automatic, never on a timer — only when
  someone presses the button, and never at all with
  `update_check = false`.

  It happens in two steps, and the middle one is the feature rather than
  a formality. *Prepare* downloads the archive, verifies it, and shows
  what installing would do — **without writing anything**. Only then does
  *Install and restart* touch the disk.

  What gets verified before a single byte is written: the downloaded
  bytes are hashed, and that digest is looked up in GitHub's attestations
  API. An archive no release workflow produced has no attestation and is
  refused. The attestation must also name this repository, the release
  workflow, the tag being installed, and a GitHub-hosted runner. This is
  not a full Sigstore signature check and is not described as one —
  SECURITY.md states exactly where the boundary is, and
  `gh attestation verify` remains the way to check it properly.

  **Your work is never overwritten.** Config files are not replaced at
  all. A parser rule is replaced only if it is byte-identical to the one
  this binary shipped with; anything you edited, added or deleted is left
  alone, and the update tells you which rules it skipped and why. A rule
  you deleted stays deleted, and a rule of your own is never displaced by
  a shipped one arriving under the same name.

  The previous binary is kept beside the new one as `.old`, so an update
  can be undone by renaming one file. It is swept away on the next start.

  On Unix the process re-executes itself and the page reconnects on its
  own. On Windows the update installs and the process exits — restarting
  there means racing for the listening port, and shipping an untested
  restart would be worse than asking for a double-click.

  Closes #17.

### Changed

- **The project is now called kopusha.** It was `obs-viewer`, a name that
  could not be found: every search for it returns broadcasting software
  or note-taking plugins, and `obs` silently stood for "observability",
  an expansion nobody could see. Renaming was cheapest now, before a
  self-updater started writing the old asset names into installs.

  What this changes on disk:

  | was | is |
  |---|---|
  | `obs_viewer` | `kopusha` |
  | `obs_viewer.conf`, `obs_viewer_<module>.conf` | `kopusha.conf`, `kopusha_<module>.conf` |
  | `obs_viewer_settings.json` | `kopusha_settings.json` |
  | `obs_viewer-<version>-<platform>.zip` | `kopusha-<version>-<platform>.zip` |
  | `github.com/labmk/obs-viewer` | `github.com/labmk/kopusha` |

  **Existing installs need their config and settings files renamed**; the
  old names are not read. GitHub redirects the old repository URL, and
  old release tags keep the assets they were published with.

  Every entry below this one predates the rename and describes files that
  were named `obs_viewer*` at the time. They have not been rewritten,
  because a release archive's name is a fact about a published artifact
  rather than a spelling choice — and the build attestations covering
  those archives are signed over the old names permanently.

## [0.2.2] — 2026-08-02

### Added

- **Signed build provenance on every release archive.** Each zip now
  carries a Sigstore attestation recording that those exact bytes were
  produced by this repository's workflow at a named commit:

  ```bash
  gh attestation verify kopusha-<version>-<platform>.zip --repo labmk/kopusha
  ```

  The certificate is issued to the workflow run and expires with it, so
  there is no signing key to store, leak or rotate.

  This closes a gap the 0.2.0 release notes could not: `SHA256SUMS`
  shows a download is intact against a list published in the same place
  by whoever published the file, which an attacker replacing the archive
  would replace too. Provenance is tied to the build rather than to the
  publisher.

  It is **not** code signing and does not silence Gatekeeper or
  SmartScreen — that needs a certificate authority vouching for a legal
  identity, and stays open as #24.
- **Field profiling.** A panel beside the results showing, per field:
  how many rows carry a usable value, an approximate distinct count,
  and how many of the loaded files declare the field at all. Expand a
  field for its most common values with their shares; click a value to
  filter to it.

  The hardest moment for someone new is not writing the query — the DSL
  is small and there is a builder for it. It is not knowing what the
  data contains. Until now the only way to find out was to load a file
  and read rows until you had a feel for it.

  Cost is kept where it belongs: nothing is computed until the panel is
  opened, the summary is a single scan covering every field at once,
  and value distributions are fetched per field on expand because each
  needs its own `GROUP BY`. New `POST /api/profile` and
  `POST /api/profile/values`.

  "Present" means the same thing here as the `exists` filter operator —
  not NULL and not empty — so clicking through lands on exactly the row
  count the panel showed.

## [0.2.1] — 2026-08-02

### Changed

- **A new release is now actually announced.** The check has worked
  since 0.1.0 and reported through a small link in the status bar — a
  fine place for a fact and a poor place for news. It went unnoticed
  through two releases.

  There is now a notice, once, with a link to the release page. It is
  not modal: kopusha gets opened to answer a question, and the
  release will still be there afterwards. Dismissing it is remembered
  per version, so declining 0.3.0 stays declined across restarts and
  says nothing about 0.4.0. The status-bar link stays either way —
  dismissing the interruption should not discard the information.

  It still says plainly that nothing self-installs, so nobody waits for
  an update that is never coming.
- The product label in the header links to the project page. The
  repository comes from `/api/version`, so a fork changes one Go
  constant rather than a string in the frontend.

## [0.2.0] — 2026-08-02

### Added

- **Time histogram.** A strip above the table showing record counts over
  time for the current filter. Drag across it to narrow the time range —
  it writes into the same time filter typing uses, and applies on its
  own, because a completed gesture should not need a confirming click.

  Bucket width is derived from the span of the *filtered* data, so
  narrowing to five minutes re-resolves to seconds instead of
  collapsing to one bar. The bar count is capped, which is what keeps
  an aggregate that runs on every query cheap. New `POST /api/histogram`.
- **Shareable views.** Filters, time range, sort, page size and hidden
  columns are encoded into the URL, and **Copy link** puts it on the
  clipboard. A refresh no longer loses the query.

  The state lives in the URL **fragment**, never the query string:
  filter values are log content — hostnames, user names, message
  fragments — and anything before the `#` reaches the server, its access
  log, and the `Referer` header of any outbound link. Loaded files are
  deliberately excluded; a path is meaningful only on the machine that
  produced it, so the recipient opens their own files and gets the
  sender's question applied to them.
- **Rule builder.** Paste sample lines and kopusha infers a
  `parsers.d/` rule — a regex with named captures, plus a Go time
  layout — then shows the rows it would produce before anything is
  written. Rename the fields, save, and the rule applies to the next
  load without a restart.

  The preview runs the candidate through the real `line` adapter over a
  temp file rather than reimplementing it, so it cannot disagree with
  what a load will produce.

  Until now the rule system — the part of this project with no
  substitute — was reachable only by hand-writing a Go regex into a
  YAML file from documentation, which is the exact skill the tool
  exists to make unnecessary.

  New endpoints: `GET /api/rules`, `POST /api/rules/suggest`,
  `POST /api/rules/preview`, `POST /api/rules/save`. New package
  `internal/parsers`, which now owns `parsers.d/` and the loader
  registry.
- **`POST /api/files/explain`.** When a file matches no rule, report
  every adapter's score *and* the reason it declined, the first
  non-blank line as the parser sees it, and any encoding trait that
  breaks matching invisibly — byte-order mark, CRLF, NUL bytes, invalid
  UTF-8. Read-only; it loads nothing.

  Shown automatically when a load fails, with a button that opens the
  rule builder seeded with that line. The scores already existed inside
  `Registry.Pick` and were discarded; the per-adapter reasons are new,
  supplied through the optional `Explainer` interface.
- **`ts_use_mtime_year`** in the `line` rule schema, for formats that
  carry month and day but no year — syslog's `Mar 18 06:00:00`. Those
  previously parsed to year 0, which sorted correctly and matched no
  time filter. Mutually exclusive with `ts_use_mtime_date`; setting
  both now fails rule compilation instead of resolving silently.
- **Parquet, read and write.** Export the current filtered view as
  Parquet, and load Parquet files back in. The DuckDB parquet extension
  is already statically linked, so this downloads nothing and works
  air-gapped. Format is chosen by the output extension.

  Measured on a 2,500-row fixture: 1,033,196 bytes as NDJSON,
  104,964 bytes as Parquet — about 10:1 — with types and nested
  structures surviving the round trip.

  New `REQ-DT-10` row in REQUIREMENTS.md, with a fixture generated by
  the export path itself.
- `DirectSQLIngester`, an extension to the loader contract for formats
  DuckDB reads with something other than `read_json_auto`.

### Changed

- **The result table is virtualised.** Only the rows in view are in the
  DOM. Measured: a 5,000-row page renders 50 row elements instead of
  5,000.
- **Row expansion moved to a side panel.** Clicking a row opens its full
  contents beside the table instead of expanding in place. Expanding
  in place pushed the following rows off screen, and — the reason it had
  to change — variable row heights make windowing impractical.

  The panel is a field list rather than a JSON blob, navigable with
  `j`/`k` or the arrow keys, closed with `Escape`.
- Release archives are **zip on every platform**. One format, one set of
  instructions.
- Removed references to other products throughout the repository.

### Fixed

- **Time-range bounds were compared as text.** Every column in the union
  is cast to VARCHAR, so a bound was matched lexicographically against
  the rendered form `2026-05-20 10:00:00` — meaning the same instant
  written `2026-05-20T10:00:00Z` sorted *after* it and the filter
  silently matched nothing. That held only while every bound came from
  one input widget emitting one shape. Bounds are now compared as
  timestamps, so any spelling of an instant selects the same rows.
- **Export wrote to a folder the user was no longer looking at.**
  Navigating the dialog's directory browser changed nothing unless
  **Select this folder** was clicked, so browsing somewhere and pressing
  Export wrote to the seeded path while the intended folder was on
  screen directly above it. The output path now tracks the folder being
  browsed, and the dialog opens in the last-used directory rather than
  the home directory. (#25)
- **Parquet was unreachable from the UI.** The engine chose the export
  format from the output extension, but the export dialog hard-coded
  `.ndjson` and never mentioned Parquet, and the file browser hid
  `.parquet` files so an exported file could not be browsed back to.
  Both halves of the round trip existed and neither could be clicked.
  The dialog now has a format selector driven by a single list, and
  `.parquet`/`.pq` are listed by the browser.
- The file browser closed after a failed load, discarding the error it
  had just set. It read its own `error` state through a stale closure.

## [0.1.1] — 2026-08-01

### Removed

- `react-window` as a dependency. It was declared but **never imported**
  — the virtualisation it implied was never built. Removing it also
  removes four packages from the SBOM (82 → 78 components).

### Fixed

- **Documentation overclaimed.** The README advertised a "Virtualised
  table" and ARCHITECTURE credited `react-window` for "virtual
  scrolling". Neither was true: every row of the current page is
  rendered. Both now say what the code does, and the missing
  virtualisation is recorded as a known limitation rather than an
  implicit promise.
- Pinned `typescript` to `^6`. The OpenAPI client generator declares an
  over-permissive peer range (`>=5.5.3`), so a transitive bump to
  TypeScript 7 satisfied it and then broke the build on an API that no
  longer exists. There is no newer generator release that handles 7.

### Changed

- Dependency updates within their existing ranges: Radix UI 1.1.15 →
  1.1.23, TanStack Query 5.100.13 → 5.101.4, Playwright 1.60.0 →
  1.62.1.
- Documentation consolidated: the agent brief was dissolved into
  CONTRIBUTING.md, which now carries house style and release chores.

React 19, Vite 8 and `@vitejs/plugin-react` 6 are available but not
taken — those are major upgrades, not dependency maintenance.

## [0.1.0] — 2026-08-01

First public release. There is no prior published version, so everything
here is new; the notes call out the decisions a reader is most likely to
want explained.

### Added

- Single-binary log/metric/trace viewer: Go backend, embedded DuckDB
  query engine, React SPA bundled via `go:embed`. No runtime
  dependencies.
- Ingest for NDJSON (direct DuckDB path), Windows EVTX, XML, and
  block- and line-structured text logs through a pluggable adapter
  layer with confidence-scored format detection.
- Rule-driven text parsing: new line/block/XML formats are added by
  dropping a YAML file into `parsers.d/`, with no recompile. Five line
  variants, one block variant, and a generic XML row-element rule ship
  by default.
- Heterogeneous schema queries — files with unrelated field sets load
  together, and queries union them with `NULL` fill.
- Nested field filtering: JSON objects materialise as DuckDB `STRUCT`s
  and their dotted sub-paths are filterable and appear in the field
  picker.
- Visual query builder with ten operators, plus a pipeline-style text DSL
  that round-trips with it.
- Time filtering with explicit UTC offsets, avoiding DST ambiguity.
- Result table with expandable rows and per-schema persisted column
  widths. (This entry originally said "virtualised", which was never
  true — corrected in 0.1.1.)
- NDJSON export, optionally copying the binary alongside the data so a
  recipient can open the result with no setup.
- Module system for optional sub-features with their own Go handlers,
  React tab, and assets. No modules ship by default.
- OpenAPI spec generated from `swag` annotations, driving a generated
  TypeScript client.
- Release notification: at startup kopusha asks the GitHub releases
  API whether a newer version exists and, if so, the status bar links to
  its release page. `GET /api/update` exposes the result.
- Parser rule manifest: `build.sh` records the SHA-256 of every
  `parsers.d/` rule into `parsers.d.sha256`, which `go:embed` compiles
  into the binary. `--verbose` reports which rules differ from shipped.
- `THIRD-PARTY-NOTICES.md` and a CycloneDX SBOM (`sbom.cdx.json`),
  regenerated by `scripts/generate-sbom.py` and shipped with every
  release.

### Security

- Binds `127.0.0.1` by default. A non-loopback `listen` is honoured
  only when a TLS certificate is supplied; otherwise the server warns
  and falls back to loopback. There is no authentication layer — see
  [SECURITY.md](./SECURITY.md) for the threat model.
- DuckDB extensions are statically linked; kopusha never downloads
  an extension at runtime, which is what makes air-gapped use safe.
- **kopusha never downloads or executes code.** The release check
  reports a version string and nothing more, so there is no path by
  which a compromised release channel could reach an existing install.
  Signed, user-initiated updates are deferred — see
  [docs/SELF_UPDATE_PROPOSAL.md](./docs/SELF_UPDATE_PROPOSAL.md).

### Notes

- **Every dependency compiled into the binary is permissive** — MIT,
  BSD, Apache-2.0, ISC. EVTX parsing uses
  `www.velocidex.com/golang/evtx` rather than the more commonly seen
  `0xrawsec/golang-evtx`, which is GPL-3.0 and could not be statically
  linked into an MIT-licensed binary. The Velocidex parser also returns
  errors where the other panicked from inside its own goroutine, so a
  malformed `.evtx` can no longer terminate the process.
- **The release check is on by default** and is the only outbound
  request kopusha makes. It sends nothing about the host beyond what
  any HTTP request reveals. `update_check = false` in
  `kopusha.conf`, or `--no-update-check`, removes it entirely — after
  which the binary makes no network requests at all.
- **EVTX column layout** follows the Velocidex parser: the event ID is
  at `Event.System.EventID.Value`, and `EventData` entries are keyed by
  name.

[Unreleased]: https://github.com/labmk/kopusha/compare/v0.4.0...HEAD
[0.4.0]: https://github.com/labmk/kopusha/releases/tag/v0.4.0
[0.3.12]: https://github.com/labmk/kopusha/releases/tag/v0.3.12
[0.3.11]: https://github.com/labmk/kopusha/releases/tag/v0.3.11
[0.3.10]: https://github.com/labmk/kopusha/releases/tag/v0.3.10
[0.3.9]: https://github.com/labmk/kopusha/releases/tag/v0.3.9
[0.3.8]: https://github.com/labmk/kopusha/releases/tag/v0.3.8
[0.3.7]: https://github.com/labmk/kopusha/releases/tag/v0.3.7
[0.3.6]: https://github.com/labmk/kopusha/releases/tag/v0.3.6
[0.3.5]: https://github.com/labmk/kopusha/releases/tag/v0.3.5
[0.3.4]: https://github.com/labmk/kopusha/releases/tag/v0.3.4
[0.3.3]: https://github.com/labmk/kopusha/releases/tag/v0.3.3
[0.3.2]: https://github.com/labmk/kopusha/releases/tag/v0.3.2
[0.3.1]: https://github.com/labmk/kopusha/releases/tag/v0.3.1
[0.3.0]: https://github.com/labmk/kopusha/releases/tag/v0.3.0
[0.2.2]: https://github.com/labmk/kopusha/releases/tag/v0.2.2
[0.2.1]: https://github.com/labmk/kopusha/releases/tag/v0.2.1
[0.2.0]: https://github.com/labmk/kopusha/releases/tag/v0.2.0
[0.1.1]: https://github.com/labmk/kopusha/releases/tag/v0.1.1
[0.1.0]: https://github.com/labmk/kopusha/releases/tag/v0.1.0
