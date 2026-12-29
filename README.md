# GX6 Apps — F-Droid repo

**All GX6 Android apps, free and unlimited, with updates and changelogs.**
Created by **GeniusX6 (Adhip Pandey)**.

Add this repo once in the F-Droid app and every GX6 app below installs
and updates automatically, with its changelog shown per version:

- **Repo URL:** https://geniusx6techtips.github.io/gx6-fdroid/fdroid/repo
- **Fingerprint:** `E6FC8ED0E0E34F370472CF085420B2CDE0F9C71BEA15C090D0920928A3148224`
- **One-tap add link:** https://geniusx6techtips.github.io/gx6-fdroid/fdroid/repo?fingerprint=E6FC8ED0E0E34F370472CF085420B2CDE0F9C71BEA15C090D0920928A3148224

![Add GX6 Apps repo QR code](add-repo-qr.png)

## Add it (users, once)

1. Install the [F-Droid app](https://f-droid.org/) if you don't have it.
2. Scan the QR code above, or tap the one-tap add link, or in F-Droid
   go to Settings → Repositories → + and paste the repo URL.
3. Check the fingerprint matches the one above, then add it.
4. Search "GX6" — install any app. Updates and changelogs arrive in
   F-Droid automatically from then on.

## Apps in this repo

| App | Package | Version here | Source |
|---|---|---|---|
| GX6 Find | `com.geniusx6.gx6find` | 1.5 (6) | [gx6-find](https://github.com/Geniusx6techtips/gx6-find) |
| GX6 Share | `com.geniusx6.gx6share` | 1.0 (1) | [gx6-share](https://github.com/Geniusx6techtips/gx6-share) |
| GX6 Remote | `com.geniusx6.gx6remote` | 1.6 (7) | [gx6-remote](https://github.com/Geniusx6techtips/gx6-remote) |
| GX6 Cam | `com.geniusx6.gx6cam` | 1.4 (5) | [gx6-cam](https://github.com/Geniusx6techtips/gx6-cam) |
| GX6 Sound | `com.geniusx6.gx6sound` | 1.2.0 (4) | [gx6-sound](https://github.com/Geniusx6techtips/gx6-sound) |
| GX6 Sentinel | `com.geniusx6.watchtower` | 2.4.0 (8) | [Watchtower](https://github.com/Geniusx6techtips/Watchtower) |

GX6 Turbo is Linux/Windows desktop software, so it is not in this
Android repo — get it from
[gx6-turbo releases](https://github.com/Geniusx6techtips/gx6-turbo/releases).

Every APK here is the same release-signed APK published on each app's
GitHub releases (same signing key per app), so F-Droid updates install
over GitHub installs and vice versa. GX6 Find depends on Apple's non-free iCloud service for the
Apple-device page (NonFreeNet) — see its description for the honest limit.
GX6 Sentinel was formerly GX6 Watch Tower (same package, updates in place);
it is not containrrr/watchtower or any other product named Watchtower. No ads, no accounts, no tracking in any GX6 app.

## Publish an update + changelog (same steps every app)

1. Build the app's new release-signed APK the usual way and publish its
   GitHub release with changelog, like every GX6 app.
2. Write the F-Droid changelog for the new versionCode (max 500
   characters, shown in the F-Droid client):
   `fdroid/metadata/<package>/en-US/changelogs/<versionCode>.txt`
   The script stops and creates a template if you forget.
3. Run:
   ```bash
   ./publish-fdroid.sh path/to/App-vX.Y.apk
   ```
   It copies the APK in, rebuilds the signed index, and lists exactly
   which files changed.
4. Upload/commit those changed files to this repo
   (`Geniusx6techtips/gx6-fdroid`). GitHub Pages serves the update;
   users' F-Droid apps pick it up with the changelog.

First-time tool setup: `python3 -m venv .venv && .venv/bin/pip install fdroidserver segno`
(needs JDK 17 + Android SDK; paths default to the GX6 workspace
toolchains, override with `JAVA_HOME` / `ANDROID_HOME`).

## ⚠️ Signing key — back it up offline twice

`fdroid/keystore.p12` + `fdroid/config.yml` sign this repo's index.
They are **never** committed or uploaded (gitignored). Back both up
offline in **two** places. If they are lost, a new key means a new
repo fingerprint and every user must remove and re-add the repo.

## Licence

MIT — see each app's source repository. GX6 apps by GeniusX6 (Adhip Pandey)
are independent, unofficial apps, not affiliated with, endorsed by, or
sponsored by Apple, Google, Samsung, the Home Assistant project, or F-Droid.
All product and company names are trademarks of their respective owners and
are used only to describe compatibility.
