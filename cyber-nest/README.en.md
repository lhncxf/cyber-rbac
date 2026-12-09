<div align="center">

# <img alt="cyber-nest" width="28" valign="middle" src="./docs/images/logo/logo.png"> cyber-nest

**Enterprise RBAC permission management backend with NestJS**

[![Node.js](https://img.shields.io/badge/Node.js-20+-339933?logo=node.js)](https://nodejs.org/)
[![NestJS](https://img.shields.io/badge/NestJS-11-E0234E?logo=nestjs)](https://nestjs.com/)
[![TypeORM](https://img.shields.io/badge/TypeORM-0.3-fa0303)](https://typeorm.io/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?logo=mysql)](https://www.mysql.com/)
[![Redis](https://img.shields.io/badge/Redis-7.x-DC382D?logo=redis)](https://redis.io/)
[![中文](https://img.shields.io/badge/中文-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.md)

</div>

![](./docs/images/rainbow.png "rainbow.png")

## Introduction

**cyber-nest** is the **backend service** of the [cyber](../) suite — an enterprise RBAC permission management system built with NestJS 11 + TypeORM + MySQL + Redis. It pairs with the web admin [cyber-pc](../cyber-pc), the desktop client [cyber-electron](../cyber-electron), and the mobile client [cyber-app](../cyber-app). All REST endpoints share the `/api/v1` prefix, and the Swagger docs are served at `http://localhost:3000/api-docs`.

## Key Features

- 🔐 **Security** — JWT + Redis dual-session modes (`jwt` / `redis-token`, switchable), token renewal, JTI blacklist, multi-device mutual exclusion, bulk revocation
- 🛡️ **Fine-grained permissions** — RBAC model + 5-level data permission (all / dept & sub / dept only / self / custom); unified menu / button / API governance
- 🔑 **Multi-channel login** — account password (captcha), SMS code, QR-code login, WeChat Mini Program (silent / phone-number / bind)
- ⚡ **Code generator** — reads table metadata and scaffolds full CRUD for frontend & backend via Velocity templates (classic / curd × TypeScript / JavaScript)
- 📦 **Complete system modules** — user, role, menu, department, dictionary, system config, notice, operation log
- 🔌 **Real-time** — SSE push: online users, dictionary sync, notices, system messages
- 🗄️ **Multiple storage backends** — Aliyun OSS / MinIO / local, plus Aliyun OCR
- 📊 **Auditing** — automatic operation logging, auto-filled audit fields, daily-rotating Winston logs

## Feature List

| Module             | Prefix       | Main capabilities                                                       |
| :----------------- | :----------- | :---------------------------------------------------------------------- |
| Auth               | `/auth`      | password / SMS login, captcha, QR-code login, refresh token, logout     |
| WeChat Mini Program| `/wxma/auth` | silent login, phone-number login, bind mobile                           |
| User               | `/users`     | CRUD, pagination (data permission), import / export / template, profile, password, bindings |
| Role               | `/roles`     | CRUD, assign menu permissions, role-dept data permission                |
| Menu               | `/menus`     | CRUD, dynamic `routes`, dropdown tree                                   |
| Department         | `/depts`     | tree list (data permission), CRUD                                       |
| Dictionary         | `/dicts`     | dict + dict-item two-level CRUD; changes broadcast via SSE              |
| System config      | `/configs`   | param CRUD, cache refresh                                               |
| Notice             | `/notices`   | CRUD, publish / revoke, read, targeted SSE push                         |
| Operation log      | `/logs`      | pagination, traffic trend / overview stats                              |
| File               | `/files`     | upload / delete (OSS / MinIO / local) + OCR                             |
| Code generator     | `/codegen`   | table query, field config, preview, zip download                        |
| Real-time (SSE)    | `/sse`       | connection, online count                                                |

> Every path carries the global `/api/v1` prefix — e.g. the user endpoints are at `/api/v1/users`.

## Tech Stack

- **NestJS 11** + TypeScript 5.9
- **TypeORM 0.3** + MySQL 8.0+ (`mysql2`)
- **Redis 7.x+** (`ioredis` + `@liaoliaots/nestjs-redis`) — token sessions, permission cache, captcha, rate limiting
- **JWT** (`@nestjs/jwt` + `passport-jwt`)
- **Swagger** (`@nestjs/swagger` + `swagger-ui-express`)
- **Logging** Winston + daily rotation
- **Others** svg-captcha, xlsx, velocityjs, jszip, ali-oss, minio, Aliyun OCR SDK

## Quick Start

**Prerequisites**: Node.js ≥ 20.17 · pnpm ≥ 8 · MySQL 8.0+ · Redis 7.x+

1. Import the database: `sql/mysql/cyber_admin.sql` (16 base tables + seed data)
2. Configure `.env.dev` (database, Redis, JWT, OSS, WeChat Mini Program, etc.)
3. Install dependencies: `pnpm install`
4. Start the service:
   - **Option A (recommended)**: open in WebStorm / VS Code and run `start:dev`
   - **Option B (CLI)**:
     ```bash
     pnpm run start:dev
     ```
   After startup, open [http://localhost:3000/api-docs](http://localhost:3000/api-docs); if the Swagger docs load, the backend is running.
5. (Optional) Start the frontend: run [cyber-pc](../cyber-pc), visit [http://localhost:5566](http://localhost:5566), and log in with `admin` / `123456`.

## Configuration

Config is layered as `.env` (base) → `.env.dev` / `.env.prod`, grouped via `registerAs` in `src/config/`:

| Group            | Key variables                                                                                |
| :--------------- | :------------------------------------------------------------------------------------------- |
| App base         | `NODE_ENV`, `APP_PORT`, `SESSION_TYPE` (jwt \| redis-token)                                  |
| MySQL            | `MYSQL_HOST` / `MYSQL_PORT` / `MYSQL_USER` / `MYSQL_PASSWORD` / `MYSQL_DB`                   |
| Redis            | `REDIS_HOST` / `REDIS_PORT` / `REDIS_DB` / `REDIS_PASSWORD`                                  |
| JWT              | `JWT_SECRET_KEY` / `JWT_EXPIRES_IN` / `JWT_ISSUER`                                           |
| File storage     | `OSS_TYPE` (aliyun \| minio \| local) + per-storage sub-config + upload limits               |
| WeChat Mini Program | `WX_MINIAPP_APP_ID` / `WX_MINIAPP_APP_SECRET`                                            |

## Directory structure

```text
cyber-nest/
├── src/
│   ├── main.ts                   # App entry (global prefix /api/v1, Swagger, CORS)
│   ├── app.module.ts             # Root module
│   ├── auth/                     # Auth center (login / captcha / QR-code / WeChat / guards / strategies)
│   ├── system/                   # System core (user / role / menu / dept / dict / config / notice / log)
│   ├── codegen/                  # Code generator (Velocity templates)
│   ├── file/                     # File upload (OSS / MinIO / local) + OCR
│   ├── message/                  # SSE real-time push
│   ├── common/                   # Shared (guards / interceptors / filters / decorators / data-permission plugin)
│   ├── config/                   # Config (typeorm / redis / oss / jwt)
│   └── types/                    # Type declarations
├── sql/mysql/cyber_admin.sql     # DB init script (16 tables)
├── docs/                         # Docs & image assets
├── .env / .env.dev / .env.prod   # Environment config
└── package.json
```

## Common commands

| Command               | Description                  |
| :-------------------- | :--------------------------- |
| `pnpm run start:dev`  | Start dev server             |
| `pnpm run build`      | Build production (`dist/`)   |
| `pnpm run start:prod` | Run production server        |
| `pnpm run lint`       | ESLint check                 |
| `pnpm run lint:fix`   | ESLint fix                   |
| `pnpm run test`       | Run unit tests (Jest)        |
| `pnpm run test:e2e`   | Run e2e tests                |

## Deployment

The production build outputs `dist/`; a `Dockerfile` and `docker/` orchestration are included for containerized deployment:

```bash
pnpm run build
pnpm run start:prod   # or: node dist/main
```
