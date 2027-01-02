# Development

Where the code of the two apps is, how they are tied to kira, and where their
build, test and design documents are.

## The repository

The phone app that verifies what a [kira](https://github.com/tpm2-trust/kira)
machine booted, before you type your disk passphrase: the machine's TPM
proves its boot state over Bluetooth LE, the phone shows a verdict, and
returns a receipt signed with a key that needs a fresh unlock every time.

- [`android/`](../android/README.md) — Kotlin / Jetpack Compose; the reference implementation.
- [`ios/`](../ios/README.md) — Swift / SwiftUI; same screens, same core, not yet compiled (written without a Mac).
- [`core.properties`](../core.properties) — the one kira commit both apps link (`core/mobile/kiracore` via gomobile).

Both apps are "Marify", bundle id `io.wiora.marify`. Rules for working on
them are in [`AGENTS.md`](../AGENTS.md); the protocol is kira's
`docs/PROTOCOL-BLE.md`, the security design `docs/SECURITY-BACKGROUND.md`.

## Build, test, design

| Document | What it holds |
|---|---|
| [android/README.md](../android/README.md) | the Android app: what a check looks like, build, release signing, the Go core, architecture, security notes, the phone salt |
| [android/TESTING.md](../android/TESTING.md) | the Android tests: the unattended emulator run, swtpm, the real-hardware checklist |
| [ios/README.md](../ios/README.md) | the iOS app: status, build (macOS, Xcode, XcodeGen), architecture |
| [ios/TESTING.md](../ios/TESTING.md) | the iOS tests |
| kira's [docs/PROTOCOL-BLE.md](https://github.com/tpm2-trust/kira/blob/dev/docs/PROTOCOL-BLE.md) | the normative protocol between phone and machine |
| kira's [docs/SECURITY-BACKGROUND.md](https://github.com/tpm2-trust/kira/blob/dev/docs/SECURITY-BACKGROUND.md) | the security design |
| kira's [docs/PHONE.md](https://github.com/tpm2-trust/kira/blob/dev/docs/PHONE.md) | the machine's side: `kira phone …`, the gate at boot |
