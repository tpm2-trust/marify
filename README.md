# Marify

Marify is a phone app that tells you whether your computer booted what you expect
**before** you type your disk passphrase. A computer protected by
[kira](https://github.com/tpm2-trust/kira) asks the phone over Bluetooth Low Energy
to check it; the computer's **TPM** (the Trusted Platform Module, the security chip on
the mainboard) signs a statement of what was booted, and Marify compares it with what
it recorded when you paired the two. You see a clear verdict - *match*, *changed* or
*failed* - and only after you agree does the phone send back a receipt, signed with a
key that needs your fingerprint, face or screen-lock PIN every single time.

It is for people who run kira on their Linux machines and want a tampered boot (for
example a modified initrd that could record the passphrase) to show up on a device the
attacker does not control. Marify can also keep one part of the disk's key, the
*phone salt*, so that the disk opens only with both your password and your phone.

<img src="android/docs/screenshots/09-verdict-match.png" alt="A match verdict" width="240"> <img src="android/docs/screenshots/10-verdict-changed.png" alt="A changed verdict" width="240">

## How it fits

Marify is one part of [tpm2-trust](https://github.com/tpm2-trust). The machine's side
is [kira](https://github.com/tpm2-trust/kira) (`kira phone …`); all checking is done
by kira's Go core, built into the app, so the app itself makes no trust decision.

```mermaid
flowchart LR
  M["machine at boot<br/>(kira, its TPM)"] <-->|"Bluetooth LE, encrypted"| P["Marify<br/>(kira's core inside)"]
  P -->|"verdict, the code to compare"| U["you"]
  U -->|"continue or reject, unlock to sign"| P
```

## Status

Experimental. The **Android** app is the reference: built and tested on emulators and
against a simulated kira machine, not yet on real Bluetooth hardware. The **iOS** app
has the same screens and core but has not been compiled yet (it was written without a
Mac). There are no published releases; you build the APK yourself.

## Requirements

- An Android phone with Android 11 or later, Bluetooth LE and a screen lock
  (PIN, pattern, password or biometrics). Keys are kept in secure hardware
  (StrongBox or the TEE); a phone that cannot do that cannot use Marify.
- A Linux machine running kira with a TPM 2.0 and a Bluetooth adapter.
- To build: JDK 17+, the Android SDK (platform 37) with an NDK, Go; details in
  [android/README.md](android/README.md#build).

## Install

Build a release APK, signed with your own key (only a signed release build belongs on a
phone that guards real machines; see [release signing](android/README.md#release-signing)):

```
cd android
./scripts/build-core.sh          # kira's Go core, from the commit in ../core.properties
./gradlew assembleRelease        # app/build/outputs/apk/release/app-release.apk
adb install app/build/outputs/apk/release/app-release.apk
```

From a kira checkout beside this one, `packaging/build-packages.sh apk` builds the
debug and release APKs into kira's `build/packages/`.

## First use: pairing a machine

1. Open Marify, allow Bluetooth and set up a screen lock if the phone has none.
2. Tap **Enrol a machine**. On the machine, on the booted system, run:

   ```
   sudo kira phone enrol --name "Thinkpad-X1"
   ```

3. The machine appears as *waiting for enrolment*. Compare the number on the machine's
   screen with the phone and confirm on both. Both sides check each other's hardware:
   the phone that the machine's TPM is genuine, the machine that the phone's key is in
   secure hardware.
4. Rebuild the machine's boot image so it carries the Bluetooth gate:
   `sudo mkinitcpio -P` (Arch) or `sudo update-initramfs -u` (Debian).

From then on, when the machine boots it asks for the phone. Tap it in Marify, read the
verdict, check that the **code** on the phone equals the code on the machine's screen,
then **continue** or **reject** and unlock to sign. After a kernel update the verdict is
*changed*, with what changed; you approve the new state once.

To let the phone keep the salt of the disk's key: `sudo kira phone salt enrol` on the
machine, and accept the verdict. Machine-side detail: kira's
[docs/PHONE.md](https://github.com/tpm2-trust/kira/blob/dev/docs/PHONE.md).

## Security notes

- **Only the phone's screen counts.** The machine's console can be faked; the phone's
  verdict and the matching code cannot.
- Nothing is signed by itself: every receipt needs a fresh unlock. Whoever knows (or
  watched) your screen-lock PIN can sign too - PIN-locked phones are supported on purpose.
- The phone keeps the phone salt only wrapped for the machine's TPM, never in the clear.
- **Losing the phone** means enrolling each machine again (`sudo kira phone enrol`
  with the new phone, `sudo kira phone unenrol` for the old one). Keep a recovery
  passphrase in a second LUKS keyslot: it opens the disk without the phone.
- The full list: [android/README.md](android/README.md#security-notes-from-protocol-blemd-13).

## Documentation

- [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) - the repository, the two apps, the pinned kira core, and an index of the build, test and design documents
- [android/README.md](android/README.md) - the Android app: what a check looks like, build, signing, architecture, security notes, the phone salt
- [android/TESTING.md](android/TESTING.md) - the Android tests, unattended on an emulator and against swtpm
- [ios/README.md](ios/README.md) - the iOS app: status, build on macOS, layout
- [ios/TESTING.md](ios/TESTING.md) - the iOS tests
- kira's [docs/PHONE.md](https://github.com/tpm2-trust/kira/blob/dev/docs/PHONE.md) and [docs/PROTOCOL-BLE.md](https://github.com/tpm2-trust/kira/blob/dev/docs/PROTOCOL-BLE.md) - the machine's side and the protocol

## Testing and contributing

Rules for working on the apps: [AGENTS.md](AGENTS.md). Tests: `android/scripts/test-emulator.sh`
runs everything unattended ([android/TESTING.md](android/TESTING.md)).

## License

No license file in this repository yet.
