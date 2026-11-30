# FAST ULTRA BOOST

**Powerful Features. Lightweight Experience.**
Developer: Vr3tH🇵🇸

A native Android utility app, built from an empty project: Kotlin, plain Android framework
views, no AndroidX, no network libraries, no permissions. Low-end first, offline first.

> **Current stage: 1 of 4 - Foundation.** Read [docs/STAGE-STATUS.md](docs/STAGE-STATUS.md)
> for exactly what exists and what does not. Nothing in the app pretends to work.

## What Stage 1 contains

| Area | Status |
|---|---|
| Independent project (`app.fastultraboost`), Gradle KTS, CI | written |
| Modular architecture: module registry, navigation, design tokens | written |
| Premium light theme (spec colors), no animations | written |
| Automatic language: en, id, es, fr, ar (RTL), ja, ko, zh + English fallback | written |
| Home: real device overview (Android/API, model, ABI, RAM, storage, battery) | written |
| About Developer page with clickable WhatsApp / YouTube / Instagram icons | written |
| Unit tests (logic, translations, colors, manifest contract) | written |
| File manager, transfer, ZIP tools, media, app manager, cleanup | **not implemented** |

"Written" means the source exists in this repository. See [docs/TEST-REPORT.md](docs/TEST-REPORT.md)
for what has actually been executed - the Gradle build and unit tests have **not** been run yet.

## Build

Requirements: JDK 17, Android SDK (platform 34), Android Studio Koala+ or the command line.

### The Gradle wrapper JAR

`gradle/wrapper/gradle-wrapper.jar` is a binary file that could not be included. Everything else
for the wrapper is present. Create the JAR once, locally, with an installed Gradle:

```
gradle wrapper --gradle-version 8.7
```

Opening the project in Android Studio also works without it. The GitHub Actions workflow
generates the wrapper automatically when the JAR is missing, so uploading the project to GitHub
needs no extra step. The run also publishes the official wrapper files as the artifact
**official-gradle-wrapper**; commit them to make the repository fully self-contained (step-by-step: [docs/WRAPPER.md](docs/WRAPPER.md)).

### Commands

```
./gradlew testDebugUnitTest     # unit tests
./gradlew lintDebug             # lint
./gradlew assembleDebug         # app/build/outputs/apk/debug/
```

## Upload to GitHub and get the APK

1. Extract `FAST-ULTRA-BOOST-FINAL.zip`.
2. Create an empty GitHub repository.
3. Upload the **contents** of the `FAST-ULTRA-BOOST` folder (including the hidden `.github` and `.gitignore`).
   With `git`: `git init && git add . && git commit -m "Stage 1" && git remote add origin <url> && git push -u origin main`.
4. Open the **Actions** tab. The workflow *Build APK* starts on every push (or run it with *Run workflow*).
5. When it finishes, open the run and download **FAST-ULTRA-BOOST-debug-apk** from *Artifacts*.
6. If the run fails, open the failed step's log; that is real feedback about the code - please report it.

> The GitHub web uploader cannot upload hidden folders by drag-and-drop in some browsers. If
> `.github` is missing in the repository, use `git push` or *Add file → Upload files* for that folder.

### Optional signed release APK

Add these repository secrets (Settings → Secrets and variables → Actions):
`SIGNING_KEYSTORE_BASE64` (base64 of your keystore), `SIGNING_STORE_PASSWORD`,
`SIGNING_KEY_ALIAS`, `SIGNING_KEY_PASSWORD`. Without them the release step is skipped.
Keystores are git-ignored and must never be committed.

## Project layout

```
app/src/main/java/app/fastultraboost/
  MainActivity.kt        host activity (no restart on language change)
  AppDestinations.kt     the only place that wires features into navigation
  core/device/           real device information (no permissions needed)
  core/format/           pure helpers (bytes, ratios)
  core/modules/          module registry (planned vs available)
  core/links/            developer links + safe external opening
  core/nav/              Screen / Destination abstractions
  core/ui/               design tokens, canvas-drawn icons, view factory
  feature/home/          device overview + planned modules
  feature/about/         developer page
app/src/main/res/        strings in 8 languages, colors, themes, icons
app/src/test/            unit tests
docs/                    architecture, status, compatibility, test report
```

## Documentation

- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) - how the foundation is meant to grow
- [docs/STAGE-STATUS.md](docs/STAGE-STATUS.md) - implemented / not implemented / tested
- [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md) - API levels, ABIs, dependencies, limitations
- [docs/WRAPPER.md](docs/WRAPPER.md) - committing the official Gradle wrapper
- [docs/TEST-REPORT.md](docs/TEST-REPORT.md) - honest record of what was run

## Panduan singkat (Indonesia)

1. Ekstrak `FAST-ULTRA-BOOST-FINAL.zip`.
2. Buat repositori GitHub baru yang kosong.
3. Unggah **isi** folder `FAST-ULTRA-BOOST` (termasuk folder tersembunyi `.github` dan file `.gitignore`).
4. Buka tab **Actions**; workflow *Build APK* berjalan otomatis (atau klik *Run workflow*).
5. Setelah selesai, buka run tersebut dan unduh **FAST-ULTRA-BOOST-debug-apk** di bagian *Artifacts*.
6. Jika gagal, salin log langkah yang merah dan kirimkan untuk diperbaiki.

Catatan: file `gradle-wrapper.jar` belum disertakan; workflow membuatnya otomatis di GitHub.
