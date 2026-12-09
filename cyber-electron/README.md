<div align="center">

# <img alt="logo" width="40" valign="middle" src="./src/assets/images/logo.png"> cyber-electron

**cyber-pc 的 Electron 桌面客户端**

[![Electron](https://img.shields.io/badge/Electron-39-47848F?logo=electron)](https://www.electronjs.org/)
[![Vue](https://img.shields.io/badge/Vue-3.5-42b883?logo=vue.js)](https://vuejs.org/)
[![Element Plus](https://img.shields.io/badge/Element%20Plus-2.10-409EFF?logo=element)](https://element-plus.org/)
[![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite)](https://vitejs.dev/)
[![English](https://img.shields.io/badge/English-00B4D8?style=for-the-badge&logo=google-translate&logoColor=white)](./README.en-US.md)

</div>

<p align="center"><img src="./public/images/rainbow.png" alt="rainbow"></p>

## 项目简介

**cyber-electron** 是 [cyber](../) 全家桶的**桌面客户端**，将 Web 管理前端 [cyber-pc](../cyber-pc) 的渲染层封装为原生桌面应用，共享 cyber-pc 的全部中后台管理功能，并叠加 Electron 原生窗口、系统托盘、应用菜单与跨平台安装包能力。配套后端 [cyber-nest](../cyber-nest)。

## 项目特色

- **原生桌面外壳** — 独立窗口（标题「赛博 Admin」、应用图标、独立进程）、系统托盘、原生应用菜单
- **完整中后台能力** — 渲染层继承自 cyber-pc，权限体系 / 多租户 / 国际化 / 多布局 / 暗黑模式 / 代码生成器等开箱即用
- **安全配置** — `contextIsolation` 开启、`nodeIntegration` 关闭、CSP 内容安全策略、http(s) 外链交系统浏览器打开
- **跨平台打包** — Windows（NSIS）、macOS（DMG）、Linux（AppImage + deb）
- **预置桌面 API** — Preload 经 `contextBridge` 暴露窗口控制 / 本地 JSON 存储 / 外链与路径打开 / 版本与平台查询，可在渲染层按需接入

## 桌面能力现状

| 能力                                           | 状态                       |
| :--------------------------------------------- | :------------------------- |
| 原生窗口（标题、图标、独立进程、DevTools）     | ✅ 已实现                  |
| 系统托盘（显示主窗口 / 退出）                  | ✅ 已实现                  |
| 原生应用菜单（编辑 / 视图 / 窗口）             | ✅ 已实现                  |
| 窗口控制 / 本地存储 / 外链打开 IPC            | ✅ 已实现（渲染层按需接入）|
| 跨平台安装包打包                               | ✅ 已实现                  |
| 全局快捷键 / 开机自启 / 自动更新               | ⬜ 未实现（可按需扩展）    |

> 渲染进程业务功能与 cyber-pc 一致，详见 [cyber-pc README](../cyber-pc)。

## 快速开始

**环境要求**：Node.js ≥ 20 · pnpm ≥ 8

```bash
npm install pnpm -g        # 安装 pnpm（已安装可跳过）
pnpm install               # 安装依赖
pnpm dev                   # 启动开发
```

开发流程（`scripts/electron-dev.mjs` 编排）：

1. 启动 Renderer Vite Dev Server（HMR），端口 **`5577`**
2. Watch 构建 Main / Preload
3. 两者就绪后拉起 Electron 加载渲染层；任一进程重新打包即自动重启 Electron

> 如 Electron 二进制下载失败，可设置镜像：`set ELECTRON_MIRROR=https://npmmirror.com/mirrors/electron/`

## 打包安装包

```bash
pnpm package:win     # Windows（NSIS）
pnpm package:mac     # macOS（DMG）
pnpm package:linux   # Linux（AppImage + deb）
```

产物输出到 `release/`，命名形如 `赛博 Admin-1.0.0-{platform}-{arch}.{ext}`。

## 数据接口

渲染层默认对接本地后端 `http://localhost:3000`（[cyber-nest](../cyber-nest)）。`.env.production` 中 `VITE_APP_API_URL` 为占位符，**打包发布前请替换为真实 API 域名**。

## 项目结构

```text
cyber-electron/
├── electron/
│   ├── main/                  # 主进程
│   │   ├── index.ts           # 窗口创建与生命周期
│   │   ├── menu.ts            # 原生菜单
│   │   ├── tray.ts            # 系统托盘
│   │   └── ipc/               # IPC handler（app / window / storage）
│   └── preload/               # Preload 脚本（contextBridge 暴露 electronAPI）
├── src/                       # 渲染进程（继承自 cyber-pc）
├── resources/                 # 应用图标 / 托盘图标
├── scripts/electron-dev.mjs   # 开发编排脚本
└── electron-builder.yml       # 打包配置
```

## 常用命令

| 命令               | 说明                              |
| :----------------- | :-------------------------------- |
| `pnpm dev`         | 启动开发（渲染 + 主进程 + preload）|
| `pnpm build`       | 构建主进程 + preload + 渲染层     |
| `pnpm package:win` | 打包 Windows 安装包               |
| `pnpm package:mac` | 打包 macOS 安装包                 |
| `pnpm package:linux`| 打包 Linux 安装包                |
