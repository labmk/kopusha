# Third-party notices

kopusha 0.4.0 is distributed as a single statically linked
executable. Every component listed here is compiled into that binary,
which is why their notices ship with it: MIT and BSD require the
copyright notice to travel with copies, and Apache-2.0 §4 requires
attribution.

kopusha's own code is MIT — see [LICENSE](./LICENSE). This file
covers everything else.

**Generated** by `scripts/generate-sbom.py`; do not edit by hand.
A machine-readable CycloneDX equivalent is in
[sbom.cdx.json](./sbom.cdx.json).

## Summary

| Licence | Components |
|---------|-----------|
| 0BSD | 1 |
| Apache-2.0 | 11 |
| BSD-2-Clause | 2 |
| BSD-3-Clause | 7 |
| ISC | 1 |
| MIT | 60 |
| PostgreSQL | 1 |

Every licence above is permissive. No component is under GPL, AGPL,
or any other reciprocal licence — a constraint enforced by policy in
[CONTRIBUTING.md](./CONTRIBUTING.md), because a copyleft dependency
would make the distributed binary undistributable under MIT.

## 0BSD

- `tslib` 2.8.1 — Runtime library for TypeScript helper functions

## Apache-2.0

- `github.com/Velocidex/ordereddict` v0.0.0-20261126150131-14d40b7b2eba
- `github.com/go-openapi/jsonpointer` v0.19.5
- `github.com/go-openapi/jsonreference` v0.20.0
- `github.com/go-openapi/spec` v0.20.6
- `github.com/go-openapi/swag` v0.19.15
- `go.yaml.in/yaml/v3` v3.0.6
- `go.yaml.in/yaml/v4` v4.0.0
- `gopkg.in/yaml.v2` v2.4.0
- `org.duckdb.third_party/fastpforlib` — Integer compression (FastPFor)
- `org.duckdb.third_party/mbedtls` — Crypto primitives
- `www.velocidex.com/golang/evtx` v0.2.1-0.20261222052740-72e6c1a4b7fc

## BSD-2-Clause

- `github.com/pkg/errors` v0.9.1
- `org.duckdb.third_party/jemalloc` — Memory allocator (Linux builds)

## BSD-3-Clause

- `github.com/Velocidex/json` v0.0.0-20220224052537-92f3c0326e5a
- `github.com/google/uuid` v1.6.0
- `golang.org/x/mod` v0.42.0
- `golang.org/x/sync` v0.24.0
- `golang.org/x/tools` v0.52.0
- `org.duckdb.third_party/re2` — Regular expressions
- `org.duckdb.third_party/zstd` — Zstandard compression (dual BSD-3/GPL-2; BSD taken)

## ISC

- `github.com/davecgh/go-spew` v1.1.2-0.20180830191138-d8f796af33cc

## MIT

- `@floating-ui/core` 1.8.1 — Positioning library for floating elements: tooltips, popovers, dropdowns, and more
- `@floating-ui/dom` 1.8.1 — Floating UI for the web
- `@floating-ui/react-dom` 2.1.10 — Floating UI for React DOM
- `@floating-ui/utils` 0.2.13 — Utilities for Floating UI
- `@radix-ui/react-arrow` 1.1.21
- `@radix-ui/react-compose-refs` 1.1.7
- `@radix-ui/react-context` 1.3.2
- `@radix-ui/react-dialog` 1.3.6
- `@radix-ui/react-dismissable-layer` 1.2.5
- `@radix-ui/react-focus-guards` 1.2.2
- `@radix-ui/react-focus-scope` 1.3.5
- `@radix-ui/react-id` 1.1.7
- `@radix-ui/react-popover` 1.4.1
- `@radix-ui/react-popper` 1.5.1
- `@radix-ui/react-portal` 1.3.1
- `@radix-ui/react-presence` 1.1.15
- `@radix-ui/react-primitive` 2.2.4
- `@radix-ui/react-slot` 1.5.4
- `@radix-ui/react-use-callback-ref` 1.1.7
- `@radix-ui/react-use-controllable-state` 1.3.4
- `@radix-ui/react-use-effect-event` 0.0.7
- `@radix-ui/react-use-layout-effect` 1.1.6
- `@radix-ui/react-use-size` 1.1.8
- `@radix-ui/utils` 0.0.6
- `@tanstack/query-core` 5.108.9 — The framework agnostic core that powers TanStack Query
- `@tanstack/react-query` 5.108.9 — Hooks for managing, caching and syncing asynchronous and remote data in React
- `@types/react` 19.3.4 — TypeScript definitions for react
- `csstype` 3.2.3 — Strict TypeScript and Flow types for style based on MDN data
- `detect-node-es` 1.1.0 — Detect Node.JS (as opposite to browser environment). ESM modification
- `get-nonce` 1.0.1 — returns nonce
- `github.com/KyleBanks/depth` v1.2.1
- `github.com/duckdb/duckdb-go-bindings` v0.20001.0
- `github.com/duckdb/duckdb-go/v2` v2.20001.0
- `github.com/go-viper/mapstructure/v2` v2.5.0
- `github.com/josharian/intern` v1.0.0
- `github.com/mailru/easyjson` v0.7.6
- `github.com/swaggo/swag` v1.16.6
- `go.duckdb.org/libduckdb/linux-amd64` v0.20001.0
- `org.duckdb.third_party/fmt` — Formatting library
- `org.duckdb.third_party/fsst` — Fast static symbol table string compression
- `org.duckdb.third_party/httplib` — HTTP client (cpp-httplib); linked since DuckDB 2.0, unused — extension auto-install is off
- `org.duckdb.third_party/hyperloglog` — Cardinality estimation
- `org.duckdb.third_party/miniz` — Deflate/inflate
- `org.duckdb.third_party/skiplistlib` — Skip list
- `org.duckdb.third_party/utf8proc` — Unicode normalisation
- `org.duckdb.third_party/yyjson` — JSON parsing
- `org.duckdb/duckdb` — Embedded analytical database engine
- `org.duckdb/duckdb-extension-autocomplete` — SQL autocomplete
- `org.duckdb/duckdb-extension-core-functions` — Core scalar functions
- `org.duckdb/duckdb-extension-icu` — ICU / timezone extension
- `org.duckdb/duckdb-extension-json` — JSON extension
- `org.duckdb/duckdb-extension-parquet` — Parquet extension
- `react` 19.3.1 — React is a JavaScript library for building user interfaces.
- `react-dom` 19.3.1 — React package for working with the DOM.
- `react-remove-scroll` 2.7.2 — Disables scroll outside of `children` node.
- `react-remove-scroll-bar` 2.3.8 — Removes body scroll without content _shake_
- `react-style-singleton` 2.2.3 — Just create a single stylesheet...
- `scheduler` 0.28.0 — Cooperative scheduler for the browser environment.
- `use-callback-ref` 1.3.3 — The same useRef, but with callback
- `use-sidecar` 1.1.3 — Sidecar code splitting utils

## PostgreSQL

- `org.duckdb.third_party/pg_query` — PostgreSQL-derived SQL parser (libpg_query)

## A note on the DuckDB components

`libduckdb_static.a` arrives prebuilt from `go.duckdb.org/libduckdb`, so no
scanner can see inside it. The DuckDB entries above were derived from
the static archives the linker actually consumes and their licences
read from the DuckDB source tree. They are marked in the SBOM with an
`kopusha:evidence` property recording that provenance, rather than
being presented as scanner output.

Full licence texts are available from each project's repository. The
DuckDB bundle's texts ship inside the `go.duckdb.org/libduckdb` modules.
