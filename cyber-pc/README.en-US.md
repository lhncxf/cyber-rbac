<div align="center">

<img alt="logo" width="40" valign="middle" src="./src/assets/images/logo.png"> cyber-pc

**Vue 3 + Vite + TypeScript Enterprise Admin Frontend**

[![Vue](https://img.shields.io/badge/Vue-3.5.38-42b883?logo=vue.js)](https://vuejs.org/)
[![Element Plus](https://img.shields.io/badge/Element%20Plus-2.14.2-409EFF?logo=element)](https://element-plus.org/)
[![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite)](https://vitejs.dev/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-3178C6?logo=typescript)](https://www.typescriptlang.org/)
[![中文](https://img.shields.io/badge/中文-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.md)

</div>

<p align="center"><img src="./public/images/rainbow.png" alt="rainbow"></p>

## Introduction

**cyber-pc** is the **web admin frontend** of the [cyber](../) suite, built with Vue 3, Vite, TypeScript, and Element Plus, and pairs with the [cyber-nest](../cyber-nest) backend. The desktop client [cyber-electron](../cyber-electron) wraps this renderer in an Electron shell.

## Key Features

- **Permission system** — dynamic routing (backend-driven), button permission `v-hasPerm`, role permission `v-hasRole`
- **Multi-tenant** — multi-tenant mode and tenant switching (gated by `VITE_APP_TENANT_ENABLED`, off by default)
- **Layouts** — Left / Top / Mix / Double — four layout modes
- **Theme system** — light / dark / follow-system, 3 theme palettes (Arco / AntD / Element Plus) + custom primary color, grayscale mode, color-blind mode
- **i18n** — vue-i18n with Chinese / English
- **Real-time** — SSE: online-user count, live dictionary sync
- **Login** — account password (with captcha), QR-code login, dual-token single-flight refresh
- **Infrastructure** — watermark, fullscreen, multi-tab, command palette, Excel import/export, rich text (WangEditor), ECharts
- **DX** — Mock data, component / API auto-import, UnoCSS, ESLint + Prettier + Stylelint + Husky + Commitlint

## Feature List

| Module          | Capability                                                                              |
| :-------------- | :-------------------------------------------------------------------------------------- |
| Dashboard       | data dashboard, online-user count (SSE)                                                 |
| System          | user (dept tree + import), role (menu / button permission), menu, dept, dict (+ items), system config, notice, system log |
| Multi-tenant    | tenant management, tenant plan, app management (requires `VITE_APP_TENANT_ENABLED`)     |
| System tools    | code generator (table select → field config → preview → download / write local)         |
| API docs        | embedded Apifox online API documentation                                                |
| Profile         | profile, my notices                                                                     |
| Component demos | CURD, table selector, rich text, image upload, dict component, icon picker, drag, VxeTable, etc. |

## Tech Stack

Vue 3.5 · Vite 8 · TypeScript 5.9 · Element Plus 2.14 · Pinia 3 · vue-router 5 · vxe-table 4.6 · ECharts 6 · vue-i18n 11 · UnoCSS · axios · exceljs · CodeMirror · WangEditor

## Quick Start

**Requirements**: Node.js `^20.19.0` or `>=22.12.0` · pnpm `>=8.0.0`

| Environment    | Version                       | Notes                                 |
| -------------- | ----------------------------- | ------------------------------------- |
| Node.js        | `^20.19.0` or `>=22.12.0`     | LTS recommended (even major versions) |
| Package manager| `pnpm >= 8.0.0`               | This project uses pnpm                |
| IDE            | [VS Code](https://code.visualstudio.com/Download) | Vue and TypeScript extensions recommended |

```bash
npm install pnpm -g        # Install pnpm (skip if already installed)
pnpm config set registry https://registry.npmmirror.com   # Set mirror (optional)
pnpm install               # Install dependencies
pnpm run dev               # Start dev server
```

After starting, visit [http://localhost:5566](http://localhost:5566) and log in with `admin` / `123456`.

## Deployment

```bash
pnpm run build             # Build, output in dist/
```

Upload `dist/` to your server and configure an Nginx reverse proxy.

## Data Interface

The frontend targets the local backend `http://localhost:3000` ([cyber-nest](../cyber-nest)) by default, and can also switch to local Mock:

- **Backend**: set `VITE_APP_API_URL=http://localhost:3000` in `.env.development` and start cyber-nest.
- **Local Mock**: set `VITE_MOCK_DEV_SERVER=true` (default `false`) to develop standalone without a backend.

## Common commands

| Command              | Description                           |
| :------------------- | :------------------------------------ |
| `pnpm run dev`       | Start dev server                      |
| `pnpm run build`     | Build production (with type checking) |
| `pnpm run build-only`| Build only (no type checking)         |
| `pnpm run preview`   | Preview build output                  |
| `pnpm run type-check`| TypeScript type checking              |
| `pnpm run lint`      | ESLint + Prettier + Stylelint         |
| `pnpm run commit`    | Interactive commit                    |
| `pnpm run deploy`    | Deploy script                         |

## Directory structure

```text
cyber-pc/
├── src/
│   ├── api/            # API wrappers (auth / system / codegen / file / common)
│   ├── components/     # Global common components (auto-imported)
│   ├── composables/    # Composables (sse / usePageTable, etc.)
│   ├── directives/     # Custom directives (v-hasPerm / v-hasRole)
│   ├── enums/          # Enums (layout / theme / language, etc.)
│   ├── lang/           # i18n (zh-cn / en)
│   ├── layouts/        # Layouts (Left / Top / Mix / Double modes)
│   ├── router/         # Router + permission guards
│   ├── stores/         # Pinia (app / user / permission / settings / tags-view / tenant / dict)
│   ├── styles/         # Global styles
│   ├── utils/          # Utils (auth / theme / tenant, etc.)
│   ├── views/          # Pages
│   ├── App.vue / main.ts / settings.ts
├── mock/               # Mock APIs
├── types/              # Global types
└── vite.config.ts
```

## Commit Conventions

Run `pnpm run commit` to invoke the interactive git commit and follow the prompts.
