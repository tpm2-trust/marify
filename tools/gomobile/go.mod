// The golang.org/x/mobile version the Go core is bound with, on Android and
// iOS: gomobile, gobind and the bind runtime must agree. android/ and ios/
// scripts/build-core.sh install the tools from here and take the same
// version into the core's module graph. Dependabot watches this file.
module github.com/tpm2-trust/marify/tools/gomobile

go 1.26.0

tool (
	golang.org/x/mobile/cmd/gobind
	golang.org/x/mobile/cmd/gomobile
)

require (
	golang.org/x/mobile v0.0.0-20260908204917-8b95e45f8d3e // indirect
	golang.org/x/mod v0.41.0 // indirect
	golang.org/x/sync v0.23.0 // indirect
	golang.org/x/tools v0.50.0 // indirect
)
