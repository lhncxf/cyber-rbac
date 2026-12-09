<div align="center">

# <img alt="cyber-nest" width="28" valign="middle" src="./docs/images/logo/logo.png"> cyber-nest

**NestJS 企业级 RBAC 权限管理系统后端**

[![Node.js](https://img.shields.io/badge/Node.js-20+-339933?logo=node.js)](https://nodejs.org/)
[![NestJS](https://img.shields.io/badge/NestJS-11-E0234E?logo=nestjs)](https://nestjs.com/)
[![TypeORM](https://img.shields.io/badge/TypeORM-0.3-fa0303)](https://typeorm.io/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?logo=mysql)](https://www.mysql.com/)
[![Redis](https://img.shields.io/badge/Redis-7.x-DC382D?logo=redis)](https://redis.io/)
[![English](https://img.shields.io/badge/English-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.en.md)

</div>

![](./docs/images/rainbow.png "rainbow.png")

## 项目简介

**cyber-nest** 是 [cyber](../) 全家桶的**后端服务**，基于 NestJS 11 + TypeORM + MySQL + Redis 构建的企业级 RBAC 权限管理系统，配套 Web 管理端 [cyber-pc](../cyber-pc)、桌面端 [cyber-electron](../cyber-electron) 和移动端 [cyber-app](../cyber-app)。所有 REST 接口统一前缀 `/api/v1`，启动后 Swagger 文档位于 `http://localhost:3000/api-docs`。

## 核心特性

- 🔐 **安全体系** — JWT + Redis 双会话模式（`jwt` / `redis-token` 可切换）、令牌续期、JTI 黑名单、多端互斥、批量失效
- 🛡️ **细粒度权限** — RBAC 权限模型 + 5 级数据权限（全部 / 部门及子 / 本部门 / 本人 / 自定义），菜单 / 按钮 / 接口统一治理
- 🔑 **多端登录** — 账号密码（图形验证码）、短信验证码、扫码登录、微信小程序（静默 / 手机号 / 绑定）
- ⚡ **代码生成器** — 读取库表元数据，按 Velocity 模板一键生成前后端 CRUD（classic / curd × TypeScript / JavaScript）
- 📦 **系统模块齐全** — 用户、角色、菜单、部门、字典、系统配置、通知公告、操作日志
- 🔌 **实时通信** — SSE 推送：在线用户数、字典同步、通知公告、系统消息
- 🗄️ **多存储后端** — 阿里云 OSS / MinIO / 本地 三选一，集成阿里云 OCR 文字识别
- 📊 **审计监控** — 操作日志自动记录、审计字段自动填充、Winston 按天轮转日志

## 功能清单

| 模块             | 路径前缀     | 主要能力                                                             |
| :--------------- | :----------- | :------------------------------------------------------------------- |
| 认证中心 auth    | `/auth`      | 密码 / 短信登录、图形验证码、扫码登录、刷新令牌、注销                |
| 微信小程序认证   | `/wxma/auth` | 静默登录、手机号登录、绑定手机号                                     |
| 用户 user        | `/users`     | CRUD、分页（数据权限）、导入 / 导出 / 模板、个人中心、改密、绑定     |
| 角色 role        | `/roles`     | CRUD、分配菜单权限、角色-部门数据权限                                |
| 菜单 menu        | `/menus`     | CRUD、动态路由 `routes`、下拉树                                      |
| 部门 dept        | `/depts`     | 树形列表（数据权限）、CRUD                                           |
| 字典 dict        | `/dicts`     | 字典 + 字典项双层 CRUD，变更触发 SSE 广播                            |
| 系统配置 config  | `/configs`   | 参数 CRUD、刷新缓存                                                  |
| 通知公告 notice  | `/notices`   | CRUD、发布 / 撤回、阅读、SSE 定向推送                                |
| 操作日志 log     | `/logs`      | 分页查询、访问趋势 / 概览统计                                        |
| 文件 file        | `/files`     | 上传 / 删除（OSS / MinIO / 本地）+ OCR                               |
| 代码生成 codegen | `/codegen`   | 表查询、字段配置、预览、打包下载                                     |
| 实时通信 message | `/sse`       | SSE 连接、在线人数                                                   |

> 所有路径前已含全局前缀 `/api/v1`，例如用户接口为 `/api/v1/users`。

## 技术栈

- **NestJS 11** + TypeScript 5.9
- **TypeORM 0.3** + MySQL 8.0+（`mysql2`）
- **Redis 7.x+**（`ioredis` + `@liaoliaots/nestjs-redis`）—— Token 会话、权限缓存、验证码、限流
- **JWT**（`@nestjs/jwt` + `passport-jwt`）
- **Swagger**（`@nestjs/swagger` + `swagger-ui-express`）
- **日志** Winston + 按天轮转
- **其他** svg-captcha、xlsx、velocityjs、jszip、ali-oss、minio、阿里云 OCR SDK

## 快速开始

**环境要求**：Node.js ≥ 20.17 · pnpm ≥ 8 · MySQL 8.0+ · Redis 7.x+

1. 导入数据库：`sql/mysql/cyber_admin.sql`（含 16 张基础表 + 初始数据）
2. 修改配置：`.env.dev`（数据库、Redis、JWT、OSS、微信小程序等）
3. 安装依赖：`pnpm install`
4. 启动服务：
   - **方式一（推荐）**：用 WebStorm / VS Code 打开，运行 `start:dev`
   - **方式二（命令行）**：
     ```bash
     pnpm run start:dev
     ```
   启动后访问 [http://localhost:3000/api-docs](http://localhost:3000/api-docs)，能打开 Swagger 文档即说明后端已正常运行。
5. 启动前端（可选）：配套 [cyber-pc](../cyber-pc) 访问 [http://localhost:5566](http://localhost:5566)，使用 `admin` / `123456` 登录。

## 配置说明

配置分为 `.env`（基础）→ `.env.dev` / `.env.prod`，在 `src/config/` 下按 `registerAs` 分组：

| 分组       | 关键配置项                                                                                   |
| :--------- | :------------------------------------------------------------------------------------------- |
| 应用基础   | `NODE_ENV`、`APP_PORT`、`SESSION_TYPE`（jwt \| redis-token）                                 |
| MySQL      | `MYSQL_HOST` / `MYSQL_PORT` / `MYSQL_USER` / `MYSQL_PASSWORD` / `MYSQL_DB`                   |
| Redis      | `REDIS_HOST` / `REDIS_PORT` / `REDIS_DB` / `REDIS_PASSWORD`                                  |
| JWT        | `JWT_SECRET_KEY` / `JWT_EXPIRES_IN` / `JWT_ISSUER`                                           |
| 文件存储   | `OSS_TYPE`（aliyun \| minio \| local）+ 各存储子配置 + 上传限制                              |
| 微信小程序 | `WX_MINIAPP_APP_ID` / `WX_MINIAPP_APP_SECRET`                                               |

## 目录结构

```text
cyber-nest/
├── src/
│   ├── main.ts                   # 应用入口（全局前缀 /api/v1、Swagger、CORS）
│   ├── app.module.ts             # 根模块
│   ├── auth/                     # 认证中心（登录 / 验证码 / 扫码 / 微信小程序 / 守卫 / 策略）
│   ├── system/                   # 系统核心（user / role / menu / dept / dict / config / notice / log）
│   ├── codegen/                  # 代码生成器（Velocity 模板）
│   ├── file/                     # 文件上传（OSS / MinIO / 本地）+ OCR
│   ├── message/                  # SSE 实时推送
│   ├── common/                   # 公共能力（守卫 / 拦截器 / 过滤器 / 装饰器 / 数据权限插件）
│   ├── config/                   # 配置（typeorm / redis / oss / jwt）
│   └── types/                    # 类型声明
├── sql/mysql/cyber_admin.sql     # 数据库初始化脚本（16 张表）
├── docs/                         # 文档与图片资源
├── .env / .env.dev / .env.prod   # 环境配置
└── package.json
```

## 常用命令

| 命令                  | 说明                       |
| :-------------------- | :------------------------- |
| `pnpm run start:dev`  | 启动开发服务               |
| `pnpm run build`      | 构建生产产物（`dist/`）    |
| `pnpm run start:prod` | 运行生产服务               |
| `pnpm run lint`       | ESLint 检查                |
| `pnpm run lint:fix`   | ESLint 修复                |
| `pnpm run test`       | 运行单元测试（Jest）       |
| `pnpm run test:e2e`   | 运行 e2e 测试              |

## 部署

生产构建输出 `dist/`，内置 `Dockerfile` 与 `docker/` 编排配置，可容器化部署：

```bash
pnpm run build
pnpm run start:prod   # 或 node dist/main
```
