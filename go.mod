module github.com/labmk/kopusha

// Require Go 1.26.6+ — Go 1.25 left upstream support when Go 1.27
// shipped (August 2026), and 1.26.6 is the first 1.26 release that
// fixes the six stdlib advisories govulncheck flags as reachable on
// 1.26.5: GO-2026-6218 (net/url quadratic resolvePath), GO-2026-6090
// (crypto/tls post-handshake messages), GO-2026-6089 (net/http h2c
// ReadHeaderTimeout), GO-2026-6088 (encoding/xml recursion depth, hit
// by the XML loader), GO-2026-5972 (encoding/asn1 recursion depth, on
// the --cert/--key path) and GO-2026-5026 (punycode labels, reached via
// the self-update fetch).
//
// `toolchain go1.26.12` pins the build environment to the newest 1.26
// patch release; the `go` line stays the floor for downstream builds.
go 1.26.6

toolchain go1.26.12

require (
	github.com/Velocidex/ordereddict v0.0.0-20261126150131-14d40b7b2eba
	github.com/duckdb/duckdb-go/v2 v2.20001.0
	github.com/swaggo/swag v1.16.6
	go.yaml.in/yaml/v3 v3.0.6
	www.velocidex.com/golang/evtx v0.2.1-0.20261222052740-72e6c1a4b7fc
)

require (
	github.com/KyleBanks/depth v1.2.1 // indirect
	github.com/Velocidex/json v0.0.0-20220224052537-92f3c0326e5a // indirect
	github.com/Velocidex/pkcs7 v0.0.0-20230220112103-d4ed02e1862a // indirect
	github.com/apache/arrow-go/v18 v18.8.0 // indirect
	github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc // indirect
	github.com/duckdb/duckdb-go-bindings v0.20001.0 // indirect
	github.com/go-openapi/jsonpointer v0.19.5 // indirect
	github.com/go-openapi/jsonreference v0.20.0 // indirect
	github.com/go-openapi/spec v0.20.6 // indirect
	github.com/go-openapi/swag v0.19.15 // indirect
	github.com/go-viper/mapstructure/v2 v2.5.0 // indirect
	github.com/goccy/go-json v0.12.0 // indirect
	github.com/google/flatbuffers v25.12.19+incompatible // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/hashicorp/golang-lru v1.0.2 // indirect
	github.com/josharian/intern v1.0.0 // indirect
	github.com/klauspost/compress v1.20.3 // indirect
	github.com/klauspost/cpuid/v2 v2.4.2 // indirect
	github.com/mailru/easyjson v0.7.6 // indirect
	github.com/pierrec/lz4/v4 v4.1.33 // indirect
	github.com/pkg/errors v0.9.1 // indirect
	github.com/zeebo/xxh3 v1.1.0 // indirect
	go.duckdb.org/libduckdb/darwin-amd64 v0.20001.0 // indirect
	go.duckdb.org/libduckdb/darwin-arm64 v0.20001.0 // indirect
	go.duckdb.org/libduckdb/linux-amd64 v0.20001.0 // indirect
	go.duckdb.org/libduckdb/linux-arm64 v0.20001.0 // indirect
	go.duckdb.org/libduckdb/windows-amd64 v0.20001.0 // indirect
	go.yaml.in/yaml/v4 v4.0.0 // indirect
	golang.org/x/exp v0.0.0-20261014143641-f0251eb4aa3e // indirect
	golang.org/x/mod v0.42.0 // indirect
	golang.org/x/sync v0.24.0 // indirect
	golang.org/x/sys v0.49.0 // indirect
	golang.org/x/text v0.43.0 // indirect
	golang.org/x/tools v0.52.0 // indirect
	gopkg.in/yaml.v2 v2.4.0 // indirect
	www.velocidex.com/golang/binparsergen v0.1.1-0.20240404114946-8f66c7cf586e // indirect
	www.velocidex.com/golang/go-pe v0.1.1-0.20251107001057-f93001158cd9 // indirect
)
