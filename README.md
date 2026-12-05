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

Use `npm run dev` for development with live reload. Build a Windows installer with `npm run dist:win`. Installer outputs are written to `apps/shell/release` by default.

## Fork details

The desktop product is Ocal Office, by Gaming Network Studio. Its application ID is `com.gamingnetworkstudio.ocaloffice`, and it uses separate `Ocal Office` (packaged) and `Ocal-Office-Dev` (development) settings folders. Internal `@genoffice/*` workspace names, CLI commands, and provider integrations retain their upstream names for compatibility.

AI features require configuring a supported provider in Settings. Genspark sign-in and upstream help/community links still point to the original services. Update publishing, analytics, and font CDN endpoints are not configured by default in source builds; configure your own release infrastructure before distribution. Existing upstream CI and Linux distribution recipes are retained for reference and need a separate release setup for this fork.

## Attribution and license

Derived from GenOffice, copyright 2026 Mainfunc, Inc., under Apache-2.0. Gaming Network Studio's modifications include product branding and application/profile identity. Original copyright notices and third-party licenses are retained in LICENSE and NOTICE. The original project documentation is in [README.upstream.md](README.upstream.md).
