# Echo (Ren'Py visual novel) → iPhone, built on GitHub Actions

Goal: build an unsigned `.ipa` of Echo 1.01 on a GitHub-hosted Mac, then sideload it
(SideStore / AltStore / Sideloadly sign it with the user's Apple ID).

## Facts checked on 2026-12-19

| Item | Finding |
|---|---|
| Game | Echo by Echo Project, https://echoproject.itch.io/echo, free, v1.01, 18+ content gate on the page |
| itch uploads | PC `5524815` (zip, 654 MB) · Linux `5524813` (tar.bz2) · Mac `5524814` · Android `5657278` |
| Original engine | Ren'Py **7.2.2** (Python 2). `.rpy` sources ship with the game, so it can be recompiled |
| Target engine | Ren'Py **8.6.2** (latest, Python 3). SDK + `renios` from https://www.renpy.org/dl/8.6.2/ |
| Lint on 8.6.2 | 4 parse errors in `extras.rpy` (dangling `yalign`), patched. After that: only warnings. 42 "image not loadable" warnings are files missing from the official release too |
| `ios_create` | Works headless (even on Linux): `renpy.sh <sdk>/launcher ios_create <project> <dest>`, 13 s, 1.1 GB Xcode project |
| Xcode project | target `Echo`, iOS 15.0+, iPhone+iPad, `TEAMID` placeholder → overridden for unsigned build |
| Runners | `macos-26` (Xcode 26.6 default), `macos-15` (Xcode 16.4 default; 26.x installed) |

## itch.io download, scripted (`scripts/itch_url.sh`)
1. GET game page with a cookie jar → `csrf_token` from `<meta name="csrf_token">`
2. POST `/echo/download_url` (csrf) → download page URL
3. GET download page → new csrf
4. POST `/echo/file/<upload_id>?source=game_download` (csrf, Referer = download page) → JSON `url`
   (signed R2 link, valid 60 s, **GET only**: HEAD returns 403)

Gotchas: a browser-like User-Agent (`Mozilla/5.0`) gets **429**; plain curl UA works.
Quick repeat requests also get 429, hence `--retry` and backoff loops.

## Workflow steps (`.github/workflows/build-ios.yml`, manual trigger only)
1. Download SDK tar.bz2 + renios zip, check SHA-256 (the tar.bz2 includes `lib/py3-mac-universal`)
2. Download Echo PC zip from itch (retries)
3. Copy `game/`, delete old `.rpyc/.rpyb/cache`, patch `extras.rpy`
4. `renpy.sh lint` (informational)
5. `renpy.sh "$SDK/launcher" ios_create` (must be an absolute launcher path), set version 1.01
6. `xcodebuild -target Echo -configuration Release -sdk iphoneos CODE_SIGNING_ALLOWED=NO …`
7. Zip `Payload/Echo.app` → `Echo-1.01-unsigned.ipa`
8. Encrypt the IPA with `age` to the public key in `ipa-recipient.txt`, publish the `.ipa.age`
   as a **GitHub Release asset** (up to 2 GB per file). The repo is **public** (free, unlimited
   Actions minutes incl. macOS), so the game must only ever be published encrypted.
   The private key is `echo-ios-key.txt` in the user's Google Drive folder (never commit it).
   Decrypt: `age -d -i echo-ios-key.txt -o Echo.ipa Echo-1.01-unsigned.ipa.age`, then put
   `Echo.ipa` in the user's Drive for sideloading.

## Status
- Verified here (Linux): steps 1–5, actionlint passes.
- **Not verifiable without a Mac:** step 6 (xcodebuild) and the IPA running on the phone.
  If 6 fails on `macos-26`, retry with runner `macos-15`.
- Also unverified: itch.io may treat GitHub's IP addresses differently (fallback: upload the
  PC zip to Google Drive / a release in the repo and fetch it from there).

## To do when resuming
1. User creates a **public** repo `echo-ios`; attach it with push access.
2. Commit these files, then `gh workflow run build-ios.yml` and watch it.
3. Download the IPA from the release, sideload it, play.

Personal use only: the repo has no game files; never publish an unencrypted IPA or game files.

## Automatic updates (The Smoke Room, Burrows)
- `check-updates.yml` runs daily (09:23 UTC) and on demand, one matrix job per game. It lists the
  itch.io uploads (`scripts/itch_uploads.sh`), picks the highest-versioned PC zip matching the
  game's pattern, and if no release titled `<Name> <version> for iPhone…` exists (and no build of
  that game is running), starts `build-ios.yml` with that upload id, `renpy_version=auto` and
  `notify=true`.
- `renpy_version=auto` reads the version from `renpy/vc_version.py` in the game zip; checksums
  for unknown versions come from renpy.org's `checksums.txt`.
- Notifications: `scripts/notify.sh` appends `<UTC time>\t<ready|build-failed|check-failed>\t<title>`
  to `status/notifications.log`. The owner's Claude scheduled task reads it daily (11:07 UTC) from
  raw.githubusercontent.com and sends one push notification. No GitHub issues/mentions, and
  automatic runs use `continue-on-error` so GitHub doesn't send failure emails.
- Keep-alive job: empty commit after 45 quiet days (GitHub disables schedules after 60).
- `release-admin.yml`: manual helper to turn a release into a draft or delete it.
- Burrows ships only compiled scripts inside one `archive.rpa`, so it must be built with its own
  Ren'Py version (auto); the prepare step only deletes `.rpyc` files that have a source next to them.
