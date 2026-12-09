<div align="center">

<img alt="logo" width="40" valign="middle" src="./src/assets/images/logo.png"> cyber-electron

**Electron desktop client for cyber-pc**

[![Electron](https://img.shields.io/badge/Electron-39-47848F?logo=electron)](https://www.electronjs.org/)
[![Vue](https://img.shields.io/badge/Vue-3.5-42b883?logo=vue.js)](https://vuejs.org/)
[![Element Plus](https://img.shields.io/badge/Element%20Plus-2.10-409EFF?logo=element)](https://element-plus.org/)
[![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite)](https://vitejs.dev/)
[![中文](https://img.shields.io/badge/中文-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.md)

</div>

<p align="center"><img src="./public/images/rainbow.png" alt="rainbow"></p>

## Introduction

**cyber-electron** is the **desktop client** of the [cyber](../) suite. It wraps the renderer of the web admin [cyber-pc](../cyber-pc) into a native desktop app, inheriting cyber-pc's full admin capabilities while adding an Electron native window, system tray, app menu, and cross-platform installers. It pairs with the [cyber-nest](../cyber-nest) backend.

## Key Features

- **Native desktop shell** — standalone window (title "赛博 Admin", app icon, dedicated process), system tray, native app menu
- **Full admin capabilities** — the renderer is inherited from cyber-pc, so permissions / multi-tenant / i18n / multiple layouts / dark mode / code generator work out of the box
- **Security** — `contextIsolation` on, `nodeIntegration` off, CSP policy, http(s) links handed to the system browser
- **Cross-platform packaging** — Windows (NSIS), macOS (DMG), Linux (AppImage + deb)
- **Prebuilt desktop API** — Preload exposes window control / local JSON storage / external-link & path opening / version & platform queries via `contextBridge`; wire them into the renderer as needed

## Desktop capability status

| Capability                                              | Status                  |
| :------------------------------------------------------ | :---------------------- |
| Native window (title, icon, process, DevTools)          | ✅ Implemented          |
| System tray (show window / quit)                        | ✅ Implemented          |
| Native app menu (Edit / View / Window)                  | ✅ Implemented          |
| Window control / local storage / open-external IPC      | ✅ Implemented (wire on demand) |
| Cross-platform installer packaging                      | ✅ Implemented          |
| Global shortcut / auto-launch / auto-update             | ⬜ Not implemented (extensible) |

> Renderer business features are identical to cyber-pc — see the [cyber-pc README](../cyber-pc).

## Quick Start

**Requirements**: Node.js ≥ 20 · pnpm ≥ 8

```bash
npm install pnpm -g        # Install pnpm (skip if already installed)
pnpm install               # Install dependencies
pnpm dev                   # Start development
```

Dev workflow (orchestrated by `scripts/electron-dev.mjs`):

1. Start the Renderer Vite Dev Server (HMR) on port **`5577`**
2. Watch-build Main / Preload
3. Once both are ready, launch Electron to load the renderer; rebuilding either process restarts Electron automatically

> If the Electron binary fails to download, set a mirror: `set ELECTRON_MIRROR=https://npmmirror.com/mirrors/electron/`

## Build installers

```bash
pnpm package:win     # Windows (NSIS)
pnpm package:mac     # macOS (DMG)
pnpm package:linux   # Linux (AppImage + deb)
```

Output goes to `release/`, named like `赛博 Admin-1.0.0-{platform}-{arch}.{ext}`.

## Data Interface

The renderer targets the local backend `http://localhost:3000` ([cyber-nest](../cyber-nest)) by default. `VITE_APP_API_URL` in `.env.production` is a placeholder — **replace it with your real API domain before shipping**.

## Project structure

```text
cyber-electron/
├── electron/
│   ├── main/                  # Main process
│   │   ├── index.ts           # Window creation & lifecycle
│   │   ├── menu.ts            # Native menu
│   │   ├── tray.ts            # System tray
│   │   └── ipc/               # IPC handlers (app / window / storage)
│   └── preload/               # Preload script (exposes electronAPI via contextBridge)
├── src/                       # Renderer (inherited from cyber-pc)
├── resources/                 # App icon / tray icon
├── scripts/electron-dev.mjs   # Dev orchestration script
└── electron-builder.yml       # Packaging config
```

## Common commands

| Command             | Description                              |
| :------------------ | :--------------------------------------- |
| `pnpm dev`          | Start dev (renderer + main + preload)    |
| `pnpm build`        | Build main + preload + renderer          |
| `pnpm package:win`  | Package Windows installer                |
| `pnpm package:mac`  | Package macOS installer                  |
| `pnpm package:linux`| Package Linux installer                  |
