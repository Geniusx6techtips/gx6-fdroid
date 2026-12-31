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
| Aura GX6 | `com.geniusx6.gx6launcher` | 3.0.0 (6) | [gx6-launcher](https://github.com/Geniusx6techtips/gx6-launcher) |
| Find GX6 | `com.geniusx6.gx6find` | 1.7 (8) | [gx6-find](https://github.com/Geniusx6techtips/gx6-find) |
| Share GX6 | `com.geniusx6.gx6share` | 1.1 (2) | [gx6-share](https://github.com/Geniusx6techtips/gx6-share) |
| Reach GX6 | `com.geniusx6.gx6remote` | 1.7 (8) | [gx6-remote](https://github.com/Geniusx6techtips/gx6-remote) |
| Lens GX6 | `com.geniusx6.gx6cam` | 1.5 (6) | [gx6-cam](https://github.com/Geniusx6techtips/gx6-cam) |
| Tune GX6 | `com.geniusx6.gx6sound` | 1.3.1 (6) | [gx6-sound](https://github.com/Geniusx6techtips/gx6-sound) |
| Guard GX6 | `com.geniusx6.watchtower` | 2.5.0 (9) | [Watchtower](https://github.com/Geniusx6techtips/Watchtower) |

GX6 Turbo is Linux/Windows desktop software, so it is not in this
Android repo — get it from
[gx6-turbo releases](https://github.com/Geniusx6techtips/gx6-turbo/releases).

Every APK here is the same release-signed APK published on each app's
GitHub releases (same signing key per app), so F-Droid updates install
over GitHub installs and vice versa. Find GX6 depends on Apple's non-free iCloud service for the
Apple-device page (NonFreeNet) — see its description for the honest limit.
Guard GX6 was formerly GX6 Sentinel / GX6 Watch Tower (same package, updates in place);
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
