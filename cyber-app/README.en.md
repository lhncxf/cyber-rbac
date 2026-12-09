<div align="center">

# <img alt="cyber-app" height="32" valign="middle" src="./public/logo.png"> cyber-app

**Enterprise RBAC admin mobile client built with uni-app + Vue 3 + TypeScript + Wot UI**

[![Vue](https://img.shields.io/badge/Vue-3.5-42b883?logo=vue.js)](https://vuejs.org/)
[![uni-app](https://img.shields.io/badge/uni--app-3.x-2b9939)](https://uniapp.dcloud.net.cn/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.x-3178c6?logo=typescript)](https://www.typescriptlang.org/)
[![Wot UI](https://img.shields.io/badge/Wot%20UI-2.x-4f8cff)](https://wot-ui.cn/)
[![中文](https://img.shields.io/badge/中文-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.md)

</div>

## Introduction

**cyber-app** is the **mobile client** of the [cyber](../) suite, built with uni-app, Vue 3, TypeScript, and Wot UI. A single codebase compiles to H5, WeChat Mini Program, and native App. It provides the mobile entry point for an enterprise RBAC admin system, including a **mobile workspace** (user / role / dept / menu / dict / notice / log management) and a **profile center**, and talks to the backend **[cyber-nest](../cyber-nest)** over REST APIs (`/api/v1`).

- Workspace menus are dynamically filtered by `perm` permission codes — fully permission-driven.
- Multiple login methods: account password, SMS, WeChat Mini Program, and QR-code login to PC.
- The dev server proxies to `http://localhost:3000` (cyber-nest) by default; configure it in `.env.development`.

## Key Features

- **Multi-platform**: H5, WeChat Mini Program, and App from one codebase.
- **Multiple login methods**: account password (with captcha), SMS code, WeChat Mini Program (silent login / phone-number login / bind phone).
- **QR-code login to PC**: scan the PC QR code and authorize on a confirmation page.
- **Mobile workspace**: RBAC admin menus shown dynamically based on permissions.
- **Dashboard**: today's UV / PV stats, traffic-trend chart, scrolling notices.
- **Profile center**: profile, account security, appearance theme, network diagnostics, agreements, about.
- **Tooling**: file-based routing, component / API auto-import, UnoCSS, ESLint + Prettier + Stylelint + Husky + Commitlint.

## Feature List

### Multiple login methods

- Account password login (with captcha)
- SMS verification-code login
- WeChat Mini Program login (silent login / phone-number login / bind phone)
- QR-code login to PC (scan → confirm → authorize)

### Home (operations dashboard)

- Today's UV / PV stat cards
- 7 / 15-day traffic-trend line chart
- Scrolling notice bar, carousel, quick navigation

### Workspace (shown dynamically based on permissions)

| Module        | Permission        | Capability                                  |
| :------------ | :---------------- | :------------------------------------------ |
| User          | `sys:user:list`  | User pagination, CRUD                       |
| Role          | `sys:role:list`   | Role CRUD, menu-permission assignment, 5-level data permission |
| Department    | `sys:dept:list`   | Department tree CRUD                        |
| Menu          | `sys:menu:list`   | Menu tree CRUD (directory / menu / button)  |
| Dictionary    | `sys:dict:list`   | Dict + dict-item two-level CRUD             |
| System config | `sys:config:list` | Param config CRUD, cache refresh            |
| Notice        | `sys:notice:list` | Notice CRUD, publish / revoke               |
| System log    | `sys:log:list`    | Operation log, traffic trend / overview     |
| App monitor   | — (not in menu)   | Embedded Spring Boot Admin panel            |

### Profile center

- Profile, complete profile
- Account security (change password, bind/unbind phone & email, unbind third-party)
- Settings (light/dark theme, network diagnostics, user agreement, privacy policy)
- About, clear cache, scan

### API modules (`src/api/`, against `/api/v1`)

`auth` · `user` · `role` · `dept` · `menu` · `dict` · `notice` · `log` · `config` · `file`

## Tech Stack

| Category    | Tech                                                                 |
| :---------- | :------------------------------------------------------------------- |
| Framework   | Vue 3.5 · uni-app 3.x                                                |
| Language    | TypeScript 5.x                                                       |
| UI library  | [Wot UI](https://wot-ui.cn/) 2.x (v2 needs a custom resolver, see note below) |
| State       | Pinia (`user`, `theme` modules)                                      |
| Routing     | uni-mini-router + `@uni-helper/vite-plugin-uni-pages` file routing   |
| Styling     | UnoCSS + UnoCSS Preset Weapp                                         |
| i18n        | vue-i18n (dependency reserved, not yet enabled)                      |
| Build       | Vite 6                                                               |
| Tooling     | ESLint 9 · Prettier · Stylelint · Husky · Commitlint · cz-git        |

> **Wot UI v2 note**: the package name and export paths differ from v1; a custom resolver is configured in `vite.config.ts`. Watch this when upgrading Wot UI.

## Quick Start

### Prerequisites

- Node.js 18+
- pnpm 8+
- WeChat Developer Tools (for the WeChat Mini Program)
- The backend [cyber-nest](../cyber-nest) (default `http://localhost:3000`)

### Install dependencies

```bash
pnpm install
```

### Run H5

```bash
pnpm run dev:h5
```

Then visit [http://localhost:5588](http://localhost:5588).

### Build H5

```bash
pnpm run build:h5
```

The build output goes to `dist/build/h5` by default and can be deployed to Nginx, OSS, or any static host.

## WeChat Mini Program

### Development

```bash
pnpm run dev:mp-weixin
```

Then open WeChat Developer Tools and import the `dist/dev/mp-weixin` directory.

### Production build

```bash
pnpm run build:mp-weixin
```

The output goes to `dist/build/mp-weixin`. Import it in WeChat Developer Tools to preview, upload, and submit for review.

### WeChat Developer Tools settings

After importing, go to **Details** → **Local Settings** and, for development:

- Check **Do not verify domain names, web-view (business domain), TLS versions and HTTPS certificates**.
- Check **ES6 to ES5**.
- Uncheck **Filter dependent files** to avoid components failing to load.
- If components misbehave, try clearing cache, recompiling, and reloading the project config.

## Backend connection

- API prefix: `/api/v1`
- Dev proxy: in `.env.development`, `VITE_APP_BASE_API` (`/dev-api`) → `VITE_APP_API_URL` (default `http://localhost:3000`)
- Prod proxy: in `.env.production`, `VITE_APP_BASE_API` (`/prod-api`) → `VITE_APP_API_URL` (**replace with your API domain before deploying**)

## Common commands

| Command                   | Description                     |
| :------------------------ | :------------------------------ |
| `pnpm run dev:h5`         | Start H5 dev server             |
| `pnpm run build:h5`       | Build H5 production bundle      |
| `pnpm run dev:mp-weixin`  | Compile WeChat Mini Program dev |
| `pnpm run build:mp-weixin`| Build WeChat Mini Program prod  |
| `pnpm run dev:app`        | Start App dev compilation       |
| `pnpm run build:app`      | Build App production bundle     |
| `pnpm run type-check`     | TypeScript type checking        |
| `pnpm run lint:eslint`    | ESLint check & fix              |
| `pnpm run lint:prettier`  | Prettier format                 |
| `pnpm run lint:stylelint` | Stylelint check & fix           |

## Directory structure

```text
cyber-app/
├── public/                       # Static assets (logo, favicon, etc.)
├── src/
│   ├── api/                      # API requests (auth/user/role/dept/menu/dict/notice/log/config/file)
│   ├── components/               # Common & business components (incl. chart components)
│   ├── composables/              # Composables
│   ├── config/                   # Project config (menu / permission mapping, etc.)
│   ├── constants/                # Constants
│   ├── enums/                    # Enums
│   ├── layouts/                  # Page layouts
│   ├── pages/                    # Page files (file-based routing)
│   │   ├── index/                # Home (operations dashboard)
│   │   ├── work/                 # Workspace (RBAC admin)
│   │   ├── mine/                 # Profile center
│   │   ├── login/                # Login
│   │   └── qr-code-confirm/      # QR-code login to PC confirmation
│   ├── router/                   # Router config
│   ├── static/                   # App static assets
│   ├── store/                    # Pinia state (user, theme)
│   ├── styles/                   # Global styles
│   ├── types/                    # Type declarations
│   ├── utils/                    # Utilities (incl. permission helpers)
│   ├── App.vue                   # Root component
│   └── main.ts                   # Entry file
├── manifest.config.ts            # uni-app app config (source)
├── pages.config.ts               # Pages / tabBar generation config (source)
├── unocss.config.ts              # UnoCSS config
└── vite.config.ts                # Vite config
```

> The project uses `@uni-helper/vite-plugin-uni-pages` / `uni-layouts` to generate `pages.json` and `manifest.json` from `*.config.ts` source files — do not edit the generated files directly.

## Commit conventions

Run `pnpm run commit` to invoke the interactive git commit and follow the prompts.
