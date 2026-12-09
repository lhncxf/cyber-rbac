<div align="center">

# <img alt="cyber-app" height="32" valign="middle" src="./public/logo.png"> cyber-app

**基于 uni-app + Vue 3 + TypeScript + Wot UI 的企业级 RBAC 管理系统移动端**

[![Vue](https://img.shields.io/badge/Vue-3.5-42b883?logo=vue.js)](https://vuejs.org/)
[![uni-app](https://img.shields.io/badge/uni--app-3.x-2b9939)](https://uniapp.dcloud.net.cn/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.x-3178c6?logo=typescript)](https://www.typescriptlang.org/)
[![Wot UI](https://img.shields.io/badge/Wot%20UI-2.x-4f8cff)](https://wot-ui.cn/)
[![English](https://img.shields.io/badge/English-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.en.md)

</div>

## 项目简介

**cyber-app** 是 [cyber](../) 全家桶的**移动端**，基于 uni-app、Vue 3、TypeScript 和 Wot UI 构建，一套代码同时覆盖 H5、微信小程序与 App。它为企业级 RBAC 后台管理系统提供移动入口，包含**移动工作台**（用户 / 角色 / 部门 / 菜单 / 字典 / 通知 / 日志等管理）与**个人中心**，并通过 REST API（`/api/v1`）与配套后端 **[cyber-nest](../cyber-nest)** 对接。

- 移动工作台菜单按 `perm` 权限标识动态过滤，权限驱动。
- 支持账号密码、短信、微信小程序、扫码登录 PC 等多种登录方式。
- 开发环境默认代理到 `http://localhost:3000`（即 cyber-nest），可在 `.env.development` 中修改。

## 核心特性

- **多端覆盖**：H5、微信小程序、App 一套代码编译。
- **多模式登录**：账号密码（图形验证码）、短信验证码、微信小程序（静默登录 / 手机号快捷登录 / 绑定手机号）。
- **扫码登录 PC**：移动端扫描 PC 端二维码，在确认页完成授权登录。
- **移动工作台**：基于权限动态展示的 RBAC 管理菜单。
- **首页运营看板**：今日访客数（UV）/ 浏览量（PV）统计、访问趋势图表、通知公告滚动。
- **个人中心**：个人资料、账号安全、外观主题、网络检测、协议与隐私、关于系统。
- **工程化**：页面文件路由、组件 / API 自动导入、UnoCSS、ESLint + Prettier + Stylelint + Husky + Commitlint。

## 功能清单

### 多模式登录

- 账号密码登录（图形验证码）
- 短信验证码登录
- 微信小程序登录（静默登录 / 手机号登录 / 绑定手机号）
- 扫码登录 PC（扫码 → 确认 → 授权）

### 首页（运营看板）

- 今日访客数（UV）/ 浏览量（PV）统计卡片
- 近 7 / 15 天访问趋势折线图
- 通知公告滚动条、轮播图、快捷导航

### 工作台（按权限动态展示）

| 模块     | 权限标识          | 能力                                           |
| :------- | :---------------- | :--------------------------------------------- |
| 用户管理 | `sys:user:list`  | 用户分页、增删改查                             |
| 角色管理 | `sys:role:list`   | 角色 CRUD、分配菜单权限、5 级数据权限          |
| 部门管理 | `sys:dept:list`   | 部门树形 CRUD                                  |
| 菜单管理 | `sys:menu:list`   | 菜单树 CRUD（目录 / 菜单 / 按钮三级）          |
| 字典管理 | `sys:dict:list`   | 字典 + 字典项双层 CRUD                         |
| 系统配置 | `sys:config:list` | 参数配置 CRUD、刷新缓存                        |
| 通知公告 | `sys:notice:list` | 公告 CRUD、发布 / 撤回                         |
| 系统日志 | `sys:log:list`    | 操作日志、访问趋势 / 概览                      |
| 应用监控 | —（未列入菜单）   | 内嵌 Spring Boot Admin 监控面板                |

### 个人中心

- 个人资料、完善资料
- 账号安全（修改密码、绑定 / 解绑手机号与邮箱、解绑第三方）
- 设置（外观主题明暗切换、网络检测、用户协议、隐私政策）
- 关于系统、清缓存、扫一扫

### API 模块（`src/api/`，对接 `/api/v1`）

`auth` · `user` · `role` · `dept` · `menu` · `dict` · `notice` · `log` · `config` · `file`

## 技术栈

| 类别     | 技术                                                              |
| :------- | :---------------------------------------------------------------- |
| 框架     | Vue 3.5 · uni-app 3.x                                             |
| 语言     | TypeScript 5.x                                                    |
| UI 库    | [Wot UI](https://wot-ui.cn/) 2.x（v2 需自定义 resolver，见下方说明） |
| 状态管理 | Pinia（`user`、`theme` 模块）                                     |
| 路由     | uni-mini-router + `@uni-helper/vite-plugin-uni-pages` 文件路由    |
| 样式     | UnoCSS + UnoCSS Preset Weapp                                      |
| 国际化   | vue-i18n（已预留依赖，暂未启用）                                  |
| 构建     | Vite 6                                                            |
| 工程     | ESLint 9 · Prettier · Stylelint · Husky · Commitlint · cz-git    |

> **Wot UI v2 说明**：v2 的包名与导出路径与 v1 不同，`vite.config.ts` 中已通过自定义 resolver 适配。如升级 Wot UI 版本需注意此处。

## 快速开始

### 环境要求

- Node.js 18+
- pnpm 8+
- 微信开发者工具（运行微信小程序时需要）
- 配套后端 [cyber-nest](../cyber-nest)（默认 `http://localhost:3000`）

### 安装依赖

```bash
pnpm install
```

### H5 启动

```bash
pnpm run dev:h5
```

启动后访问 [http://localhost:5588](http://localhost:5588)。

### H5 打包

```bash
pnpm run build:h5
```

构建产物默认输出到 `dist/build/h5`，可部署到 Nginx、OSS、静态站点托管等服务。

## 微信小程序

### 开发调试

```bash
pnpm run dev:mp-weixin
```

编译完成后，使用微信开发者工具导入 `dist/dev/mp-weixin` 目录。

### 生产打包

```bash
pnpm run build:mp-weixin
```

构建产物默认输出到 `dist/build/mp-weixin`，在微信开发者工具中导入后即可预览、上传和提交审核。

### 微信开发者工具配置

导入项目后，进入右上角 **详情** → **本地设置**，建议开发环境按以下方式配置：

- 勾选 **不校验合法域名、web-view（业务域名）、TLS 版本以及 HTTPS 证书**。
- 勾选 **ES6 转 ES5**。
- 取消勾选 **过滤无依赖文件**，避免部分组件无法加载。
- 如遇组件加载异常，可依次尝试清除缓存、重新编译、重新载入项目配置。

## 后端对接

- API 前缀：`/api/v1`
- 开发代理：`.env.development` 中 `VITE_APP_BASE_API`（`/dev-api`）→ `VITE_APP_API_URL`（默认 `http://localhost:3000`）
- 生产代理：`.env.production` 中 `VITE_APP_BASE_API`（`/prod-api`）→ `VITE_APP_API_URL`（**部署前请替换为你的 API 域名**）

## 常用命令

| 命令                       | 说明                   |
| :------------------------- | :--------------------- |
| `pnpm run dev:h5`          | 启动 H5 开发服务       |
| `pnpm run build:h5`        | 构建 H5 生产包         |
| `pnpm run dev:mp-weixin`   | 编译微信小程序开发包   |
| `pnpm run build:mp-weixin` | 构建微信小程序生产包   |
| `pnpm run dev:app`         | 启动 App 开发编译      |
| `pnpm run build:app`       | 构建 App 生产包        |
| `pnpm run type-check`      | TypeScript 类型检查    |
| `pnpm run lint:eslint`     | ESLint 检查并修复      |
| `pnpm run lint:prettier`   | Prettier 格式化        |
| `pnpm run lint:stylelint`  | Stylelint 检查并修复   |

## 目录结构

```text
cyber-app/
├── public/                       # 静态资源（logo、favicon 等）
├── src/
│   ├── api/                      # 接口请求（auth/user/role/dept/menu/dict/notice/log/config/file）
│   ├── components/               # 通用组件与业务组件（含图表组件）
│   ├── composables/              # 组合式函数
│   ├── config/                   # 项目配置（menu 菜单 / 权限映射 等）
│   ├── constants/                # 常量定义
│   ├── enums/                    # 枚举定义
│   ├── layouts/                  # 页面布局
│   ├── pages/                    # 页面文件（文件路由）
│   │   ├── index/                # 首页（运营看板）
│   │   ├── work/                 # 工作台（RBAC 管理）
│   │   ├── mine/                 # 个人中心
│   │   ├── login/                # 登录
│   │   └── qr-code-confirm/      # 扫码登录 PC 确认页
│   ├── router/                   # 路由配置
│   ├── static/                   # 应用静态资源
│   ├── store/                    # Pinia 状态管理（user、theme）
│   ├── styles/                   # 全局样式
│   ├── types/                    # 类型声明
│   ├── utils/                    # 工具函数（含 permission 权限判断）
│   ├── App.vue                   # 应用入口组件
│   └── main.ts                   # 应用入口文件
├── manifest.config.ts            # uni-app 应用配置（源）
├── pages.config.ts               # 页面 / tabBar 生成配置（源）
├── unocss.config.ts              # UnoCSS 配置
└── vite.config.ts                # Vite 配置
```

> 项目使用 `@uni-helper/vite-plugin-uni-pages` / `uni-layouts` 等插件，由 `*.config.ts` 源文件生成 `pages.json`、`manifest.json`，请勿直接编辑生成产物。

## 提交规范

执行 `pnpm run commit` 唤起 git commit 交互，根据提示完成信息的输入和选择。
