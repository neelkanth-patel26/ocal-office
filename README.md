# Ocal Office

**By Gaming Network Studio**

A desktop office suite based on [GenOffice](https://github.com/genspark-ai/genoffice), with Docs, Sheets, Slides, PDF, Markdown, and HTML editors.

## Run locally

Requirements: Node.js 22.12 or newer, npm 10 or newer, and Rust/Cargo. Windows native builds also require Visual Studio C++ Build Tools and the Windows SDK.

```powershell
npm ci
npm run build:all
npm start
```

Use `npm run dev` for development with live reload. On Windows, install Inno Setup 6 and run `npm run dist:win` to build `dist-inno/Ocal-Office-<version>-Setup.exe`. This installer handles both new installs and in-place updates. The build leaves earlier versions in place and does not publish a release.

The [transparent Ollie mascot](apps/shell/src/renderer/src/assets/ollie.png) is used for marketing and the update dialog. The wizard uses [a white-background bitmap](apps/shell/build/ollie.bmp).

## Fork details

The desktop product is Ocal Office, by Gaming Network Studio. Its application ID is `com.gamingnetworkstudio.ocaloffice`, and it uses separate `Ocal Office` (packaged) and `Ocal-Office-Dev` (development) settings folders. Internal `@genoffice/*` workspace names, CLI commands, and provider integrations retain their upstream names for compatibility.

AI features require configuring a supported provider in Settings. Genspark sign-in and upstream help/community links still point to the original services. Update publishing, analytics, and font CDN endpoints are not configured by default in source builds; configure your own release infrastructure before distribution. Existing upstream CI and Linux distribution recipes are retained for reference and need a separate release setup for this fork.

## License

Copyright © 2026 Gaming Network Studio. **All Rights Reserved.**

This repository is **source-available / proprietary**, not open source:

| Can View Code? | Can Modify? | Can Sell? | True "Open Source"? |
| :---: | :---: | :---: | :---: |
| **Yes** | **No** | **No** | **No** |

You may view the source code for personal, educational, or evaluation purposes, but you may not modify, redistribute, or sell the software or its source code without prior written permission from Gaming Network Studio. See [LICENSE](LICENSE) for full terms.

Third-party notices and original upstream attributions are retained in [NOTICE](NOTICE) and [README.upstream.md](README.upstream.md).
