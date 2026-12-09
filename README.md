<div align="center">

# 🌈 cyber

**企业级 RBAC 权限管理系统 · 全栈开源全家桶**

NestJS 后端 · Vue 3 Web 管理端 · Electron 桌面端 · uni-app 移动端

一套代码体系覆盖 **Web / 桌面 / 移动 H5 / 微信小程序 / App** 的企业级权限管理平台。

</div>

## 项目简介

**cyber** 是一套基于 RBAC 权限模型的企业级管理系统，由四个相互配套的子项目组成：一个后端服务、一个 Web 管理前端、一个桌面客户端、一个移动端。各端通过统一的 REST API（前缀 `/api/v1`）与 SSE 实时通道协作，共享用户、角色、菜单、部门、字典、通知、日志等核心业务能力。

## 架构总览

```mermaid
flowchart LR
    N["⚙️ cyber-nest<br/>NestJS + MySQL + Redis<br/>后端 · :3000"]

    subgraph FE["前端"]
        PC["🖥️ cyber-pc<br/>Vue 3 Web 管理端<br/>:5566"]
        EL["🪟 cyber-electron<br/>Electron 桌面端<br/>:5577"]
        APP["📱 cyber-app<br/>uni-app 移动端<br/>:5588"]
    end

    N -->|REST /api/v1 + SSE| PC
    N -->|REST /api/v1 + SSE| EL
    N -->|REST /api/v1| APP
    PC -. "继承渲染层" .-> EL
```

- **cyber-nest** 是唯一后端，提供全部业务接口、认证鉴权、SSE 推送与代码生成。
- **cyber-pc** 是 Web 管理前端，是整个前端体系的主线。
- **cyber-electron** 在 cyber-pc 渲染层之上套 Electron 外壳，共享 PC 全部功能。
- **cyber-app** 是独立的 uni-app 移动端，提供移动工作台与个人中心。

## 四端速览

| 端                | 目录              | 技术栈                                              | 端口  | 定位与现状                                                              |
| :---------------- | :---------------- | :-------------------------------------------------- | :---- | :---------------------------------------------------------------------- |
| ⚙️ **cyber-nest** | `./cyber-nest`    | NestJS 11 · TypeORM · MySQL · Redis · JWT · Swagger | 3000  | 后端服务。RBAC + 5 级数据权限 + 多端登录 + SSE + 代码生成 + 多存储后端    |
| 🖥️ **cyber-pc**   | `./cyber-pc`      | Vue 3.5 · Vite 8 · Element Plus · Pinia · vxe-table | 5566  | Web 管理前端，主线版本。动态路由 / 多布局 / 主题 / i18n / Mock           |
| 🪟 **cyber-electron** | `./cyber-electron` | Electron 39 · Vue 3 · Element Plus · Vite       | 5577  | 桌面客户端，继承 pc 渲染层 + 原生窗口 / 托盘 / 菜单；版本略旧于 pc        |
| 📱 **cyber-app**  | `./cyber-app`     | uni-app · Vue 3 · Wot UI · Pinia · UnoCSS           | 5588  | 移动端（H5 / 微信小程序 / App）。移动工作台 + 个人中心 + 多模式登录       |

## 整体功能清单

> ✅ 支持 · ⚙️ 提供接口/能力 · ➖ 不适用 · 🔒 默认关闭（可开启）

### 认证与登录

| 能力                          | nest 后端 | pc Web | electron 桌面 | app 移动 |
| :---------------------------- | :-------: | :----: | :-----------: | :------: |
| 账号密码 + 图形验证码         |    ⚙️     |   ✅   |      ✅       |    ✅    |
| 短信验证码登录                |    ⚙️     |   ➖   |      ➖       |    ✅    |
| 扫码登录（PC 二维码 ↔ APP 扫码）|    ⚙️     |   ✅   |      ✅       |  ✅ 扫码  |
| 微信小程序登录                |    ⚙️     |   ➖   |      ➖       |    ✅    |
| 双 Token + 单飞刷新           |    ⚙️     |   ✅   |      ✅       |    ✅    |
| 多租户登录                    |    ⚙️     |  ✅🔒  |     ✅🔒      |    ➖    |

### 系统管理（RBAC）

| 能力                  | nest 后端 | pc Web  | electron 桌面 | app 移动 |
| :-------------------- | :-------: | :-----: | :-----------: | :------: |
| 用户管理              |    ⚙️     |   ✅    |      ✅       |    ✅    |
| 角色管理（菜单/按钮权限）|   ⚙️     |   ✅    |      ✅       |    ✅    |
| 数据权限（5 级）       |  ⚙️ SQL 注入 | 后端支持 |   后端支持    | ✅ 可配置 |
| 菜单管理              |    ⚙️     |   ✅    |      ✅       |    ✅    |
| 部门管理（树形）       |    ⚙️     |   ✅    |      ✅       |    ✅    |
| 字典管理              |    ⚙️     |   ✅    |      ✅       |    ✅    |
| 系统配置              |    ⚙️     |   ✅    |      ✅       |    ✅    |
| 通知公告（发布/撤回）   |    ⚙️     |   ✅    |      ✅       |    ✅    |
| 操作日志              |  ⚙️ 自动记录 |  ✅ 查询 |    ✅ 查询    | ✅ 查询  |
| 多租户（租户/套餐/应用）|   ⚙️     |  ✅🔒   |     ✅🔒      |    ➖    |

### 实时通信与监控（SSE）

| 能力               | nest 后端 | pc Web | electron 桌面 | app 移动 |
| :----------------- | :-------: | :----: | :-----------: | :------: |
| 在线用户数         |  ⚙️ 推送  |  ✅ 展示 |    ✅ 展示    |    ➖    |
| 字典实时同步       |  ⚙️ 推送  |  ✅ 消费 |    ✅ 消费    |    ➖    |
| 通知实时推送       |  ⚙️ 推送  |  ✅ 消费 |    ✅ 消费    |    ➖    |
| 运营看板（PV/UV）  |  ⚙️ 统计  |   ➖   |      ➖       |  ✅ 展示  |
| 应用监控           |    ➖     |   ➖   |      ➖       | ✅ 内嵌  |

### 开发与工具

| 能力                        | nest 后端 | pc Web | electron 桌面 | app 移动 |
| :-------------------------- | :-------: | :----: | :-----------: | :------: |
| 代码生成器（前后端 CRUD）   | ⚙️ Velocity 模板 |  ✅  |      ✅       |    ➖    |
| 接口文档                    |  ⚙️ Swagger | ✅ Apifox 内嵌 | ✅ Apifox 内嵌 |  ➖  |
| 文件上传（OSS / MinIO / 本地）|    ⚙️     |   ✅   |      ✅       |    ✅    |
| 阿里云 OCR 文字识别         |    ⚙️     |   ➖   |      ➖       |    ➖    |
| Mock 数据                   |    ➖     |  ✅🔒  |     ✅🔒      |    ➖    |
| Excel 导入 / 导出           |    ⚙️     |   ✅   |      ✅       |    ➖    |

### 基础设施

| 能力                       | nest 后端 | pc Web | electron 桌面 | app 移动 |
| :------------------------- | :-------: | :----: | :-----------: | :------: |
| 动态路由 / 按钮权限         |  ⚙️ 下发  |   ✅   |      ✅       | ✅ 权限过滤 |
| 国际化（中 / 英）          |    ➖     |   ✅   |      ✅       |  预留    |
| 多布局 / 暗黑 / 主题色板    |    ➖     |   ✅   |      ✅       |  明暗切换 |
| 水印 / 全屏 / 命令面板      |    ➖     |   ✅   |      ✅       |    ➖    |
| 多存储日志（Winston 轮转）  |    ⚙️     |   ➖   |      ➖       |    ➖    |

## 后端模块与接口

所有接口统一前缀 `/api/v1`，Swagger 文档：`http://localhost:3000/api-docs`

| 模块           | 前缀          | 说明                                   |
| :------------- | :------------ | :------------------------------------- |
| 认证中心       | `/auth`       | 登录 / 验证码 / 扫码 / 刷新令牌 / 注销  |
| 微信小程序认证 | `/wxma/auth`  | 静默 / 手机号 / 绑定                    |
| 用户           | `/users`      | CRUD / 导入导出 / 个人中心              |
| 角色           | `/roles`      | CRUD / 菜单权限 / 数据权限              |
| 菜单           | `/menus`      | CRUD / 动态路由                         |
| 部门           | `/depts`      | 树形 / 数据权限                         |
| 字典           | `/dicts`      | 字典 + 字典项                           |
| 系统配置       | `/configs`    | 参数 / 刷新缓存                         |
| 通知公告       | `/notices`    | 发布 / 撤回 / 阅读                      |
| 操作日志       | `/logs`       | 分页 / 访问统计                         |
| 文件           | `/files`      | 上传 / 删除 / OCR                       |
| 代码生成       | `/codegen`    | 表 / 配置 / 预览 / 下载                 |
| 实时通信       | `/sse`        | 连接 / 在线人数                         |

## 快速启动（全栈本地）

**环境要求**：Node.js ≥ 20 · pnpm ≥ 8 · MySQL 8.0+ · Redis 7.x+ · （可选）微信开发者工具

```bash
# 1️⃣ 启动后端（cyber-nest，:3000）
cd cyber-nest
mysql -u root -p < sql/mysql/cyber_admin.sql   # 导入数据库（首次）
# 编辑 .env.dev 配置 MySQL / Redis / JWT
pnpm install
pnpm run start:dev                             # 打开 http://localhost:3000/api-docs 验证

# 2️⃣ 启动 Web 管理端（cyber-pc，:5566）
cd ../cyber-pc
pnpm install
pnpm run dev                                   # 访问 http://localhost:5566，admin / 123456

# 3️⃣ 启动桌面端（cyber-electron，:5577）
cd ../cyber-electron
pnpm install
pnpm dev

# 4️⃣ 启动移动端（cyber-app，:5588）
cd ../cyber-app
pnpm install
pnpm run dev:h5                                # 访问 http://localhost:5588
```

> 💡 不想跑后端？cyber-pc / cyber-electron 支持 Mock：将 `.env.development` 的 `VITE_MOCK_DEV_SERVER` 设为 `true` 即可独立开发。

## 默认账号

| 项目 | 地址                          | 账号  | 密码    |
| :--- | :---------------------------- | :---- | :------ |
| 后端 Swagger | http://localhost:3000/api-docs | —     | —       |
| Web 管理端   | http://localhost:5566          | admin | 123456  |
| 移动端 H5    | http://localhost:5588          | admin | 123456  |

## 各端文档

| 端 | 中文 | English |
| :-- | :--- | :------ |
| cyber-nest    | [README](./cyber-nest/README.md)         | [README.en](./cyber-nest/README.en.md)       |
| cyber-pc      | [README](./cyber-pc/README.md)           | [README.en-US](./cyber-pc/README.en-US.md)   |
| cyber-electron| [README](./cyber-electron/README.md)     | [README.en-US](./cyber-electron/README.en-US.md) |
| cyber-app     | [README](./cyber-app/README.md)          | [README.en](./cyber-app/README.en.md)        |

## 目录结构

```text
cyber/
├── cyber-nest/        # ⚙️ 后端服务（NestJS）
├── cyber-pc/          # 🖥️ Web 管理前端（Vue 3）
├── cyber-electron/    # 🪟 桌面客户端（Electron，继承 cyber-pc）
├── cyber-app/         # 📱 移动端（uni-app）
└── README.md          # 本文件（聚合总览）
```

## 现状备注

- **cyber-electron** 的渲染层为 cyber-pc 较早时点的 fork，依赖版本略旧于 cyber-pc；桌面能力当前为原生窗口 / 系统托盘 / 应用菜单基础层，全局快捷键、开机自启、自动更新尚未实现。
- **数据权限**：后端已实现 5 级数据权限（SQL 层注入）；cyber-pc 角色页暂无数据范围配置入口，cyber-app 角色管理可配置。
- **默认关闭**：多租户（`VITE_APP_TENANT_ENABLED`）、Mock（`VITE_MOCK_DEV_SERVER`）、水印等开关默认关闭，按需在 `.env.*` 开启。
- **生产配置**：各前端 `.env.production` 中的 API 域名为占位符（`https://api.example.com`），部署前请替换为真实地址。
- **国际化**：cyber-app 已预留 vue-i18n 依赖但暂未启用；其余前端已支持中 / 英。

## 技术栈一览

| 层       | 选型                                                                        |
| :------- | :-------------------------------------------------------------------------- |
| 后端     | NestJS 11 · TypeORM · MySQL 8 · Redis 7 · JWT · Swagger · Winston · SSE     |
| Web 前端 | Vue 3.5 · Vite 8 · TypeScript · Element Plus · Pinia · vue-router · UnoCSS  |
| 桌面端   | Electron 39 · electron-builder · Vue 3 · Element Plus                       |
| 移动端   | uni-app · Vue 3 · Wot UI · Pinia · UnoCSS · uni-mini-router                 |
| 工程化   | pnpm · ESLint · Prettier · Stylelint · Husky · Commitlint                   |

---

<div align="center">

🌈 **cyber** · 让企业级权限管理覆盖每一个终端

</div>
