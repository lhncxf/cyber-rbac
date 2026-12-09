<div align="center">

# <img alt="logo" width="40" valign="middle" src="./src/assets/images/logo.png"> cyber-pc

**Vue 3 + Vite + TypeScript 企业级中后台前端**

[![Vue](https://img.shields.io/badge/Vue-3.5.38-42b883?logo=vue.js)](https://vuejs.org/)
[![Element Plus](https://img.shields.io/badge/Element%20Plus-2.14.2-409EFF?logo=element)](https://element-plus.org/)
[![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite)](https://vitejs.dev/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-3178C6?logo=typescript)](https://www.typescriptlang.org/)
[![English](https://img.shields.io/badge/English-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.en-US.md)

</div>

<p align="center"><img src="./public/images/rainbow.png" alt="rainbow"></p>

## 项目简介

**cyber-pc** 是 [cyber](../) 全家桶的 **Web 管理前端**，基于 Vue 3、Vite、TypeScript、Element Plus 构建，配套后端 [cyber-nest](../cyber-nest) 使用。桌面端 [cyber-electron](../cyber-electron) 即在本项目渲染层之上套 Electron 外壳。

## 核心特性

- **权限体系** — 动态路由（后端下发）、按钮权限 `v-hasPerm`、角色权限 `v-hasRole`
- **多租户** — 多租户模式与租户切换（受 `VITE_APP_TENANT_ENABLED` 控制，默认关闭）
- **多种布局** — 左侧 / 顶部 / 混合 / 双列 四种布局模式
- **主题系统** — 亮 / 暗 / 跟随系统、3 套主题色板（Arco / AntD / Element Plus）+ 自定义主色、灰色模式、色弱模式
- **国际化** — vue-i18n，中文 / 英文
- **实时通信** — SSE：在线用户数、字典实时同步
- **登录方式** — 账号密码（图形验证码）、扫码登录、双 Token 单飞刷新
- **基础设施** — 水印、全屏、多页签、命令面板、Excel 导入导出、富文本（WangEditor）、ECharts
- **开发体验** — Mock 数据、组件 / API 自动导入、UnoCSS、ESLint + Prettier + Stylelint + Husky + Commitlint

## 功能清单

| 模块     | 能力                                                                          |
| :------- | :---------------------------------------------------------------------------- |
| 首页     | 数据看板、在线用户数（SSE）                                                   |
| 系统管理 | 用户（部门树 + 导入）、角色（菜单 / 按钮权限）、菜单、部门、字典（+ 字典项）、系统配置、通知公告、系统日志 |
| 多租户   | 租户管理、租户套餐、应用管理（需开启 `VITE_APP_TENANT_ENABLED`）              |
| 系统工具 | 代码生成器（表选择 → 字段配置 → 预览 → 下载 / 写入本地）                      |
| 接口文档 | 内嵌 Apifox 在线接口文档                                                      |
| 个人中心 | 个人资料、我的通知                                                            |
| 组件演示 | CURD、列表选择器、富文本、图片上传、字典组件、图标选择器、拖拽、VxeTable 等   |

## 技术栈

Vue 3.5 · Vite 8 · TypeScript 5.9 · Element Plus 2.14 · Pinia 3 · vue-router 5 · vxe-table 4.6 · ECharts 6 · vue-i18n 11 · UnoCSS · axios · exceljs · CodeMirror · WangEditor

## 快速开始

**环境要求**：Node.js `^20.19.0` 或 `>=22.12.0` · pnpm `>=8.0.0`

| 环境类型 | 版本要求                       | 备注                                   |
| -------- | ------------------------------ | -------------------------------------- |
| Node.js  | `^20.19.0` 或 `>=22.12.0`      | 推荐 LTS 版本（主版本为偶数）          |
| 包管理器 | `pnpm >= 8.0.0`                | 项目使用 pnpm                          |
| IDE      | [VS Code](https://code.visualstudio.com/Download) | 推荐安装 Vue、TypeScript 相关插件 |

```bash
npm install pnpm -g        # 安装 pnpm（已安装可跳过）
pnpm config set registry https://registry.npmmirror.com   # 设置镜像源（可忽略）
pnpm install               # 安装依赖
pnpm run dev               # 启动开发
```

启动后访问 [http://localhost:5566](http://localhost:5566)，使用 `admin` / `123456` 登录。

## 项目部署

```bash
pnpm run build             # 构建，产物在 dist/
```

上传 `dist/` 到服务器并配置 Nginx 反向代理即可。

## 数据接口

前端默认对接本地后端 `http://localhost:3000`（[cyber-nest](../cyber-nest)），也可切换为本地 Mock：

- **对接后端**：`.env.development` 中 `VITE_APP_API_URL=http://localhost:3000`，启动 cyber-nest 即可。
- **本地 Mock**：将 `VITE_MOCK_DEV_SERVER` 设为 `true`（默认 `false`），无需后端即可独立开发。

## 常用命令

| 命令                 | 说明                          |
| :------------------- | :---------------------------- |
| `pnpm run dev`       | 启动开发服务                  |
| `pnpm run build`     | 构建生产包（含类型检查）      |
| `pnpm run build-only`| 仅构建（不做类型检查）        |
| `pnpm run preview`   | 预览构建产物                  |
| `pnpm run type-check`| TypeScript 类型检查           |
| `pnpm run lint`      | ESLint + Prettier + Stylelint |
| `pnpm run commit`    | 交互式提交                    |
| `pnpm run deploy`    | 部署脚本                      |

## 目录结构

```text
cyber-pc/
├── src/
│   ├── api/            # 接口封装（auth / system / codegen / file / common）
│   ├── components/     # 全局公共组件（自动导入）
│   ├── composables/    # 组合式函数（sse / usePageTable 等）
│   ├── directives/     # 自定义指令（v-hasPerm / v-hasRole）
│   ├── enums/          # 枚举（布局 / 主题 / 语言 等）
│   ├── lang/           # 国际化（zh-cn / en）
│   ├── layouts/        # 布局（Left / Top / Mix / Double 四种模式）
│   ├── router/         # 路由 + 权限守卫
│   ├── stores/         # Pinia（app / user / permission / settings / tags-view / tenant / dict）
│   ├── styles/         # 全局样式
│   ├── utils/          # 工具（auth / theme / tenant 等）
│   ├── views/          # 页面
│   ├── App.vue / main.ts / settings.ts
├── mock/               # Mock 接口
├── types/              # 全局类型
└── vite.config.ts
```

## 提交规范

执行 `pnpm run commit` 唤起 git commit 交互，根据提示完成信息的输入和选择。
