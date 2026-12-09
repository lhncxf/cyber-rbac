import { app, BrowserWindow, nativeImage, shell, session } from "electron";
import { join } from "node:path";
import { registerIpcHandlers } from "./ipc";
import { createMenu } from "./menu";
import { createTray } from "./tray";

let mainWindow: BrowserWindow | null = null;

function createWindow(): void {
  mainWindow = new BrowserWindow({
    width: 1400,
    height: 900,
    minWidth: 1024,
    minHeight: 700,
    show: false,
    frame: true,
    title: "赛博 Admin",
    icon: nativeImage.createFromPath(join(__dirname, "../../resources/icon.png")),
    webPreferences: {
      preload: join(__dirname, "../preload/index.cjs"),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: false,
      webSecurity: true,
    },
  });

  // F12 切换 DevTools；F5 在开发环境触发刷新
  mainWindow.webContents.on("before-input-event", (_event, input) => {
    if (input.key === "F12") {
      mainWindow?.webContents.toggleDevTools();
    } else if (input.key === "F5" && process.env.ELECTRON_RENDERER_URL) {
      mainWindow?.webContents.reload();
    }
  });

  // 拦截外部链接在系统浏览器打开
  mainWindow.webContents.setWindowOpenHandler(({ url }) => {
    if (url.startsWith("https:") || url.startsWith("http:")) {
      shell.openExternal(url);
    }
    return { action: "deny" };
  });

  // 加载页面：开发环境用 dev server URL，生产环境用打包产物
  if (process.env.ELECTRON_RENDERER_URL) {
    mainWindow.loadURL(process.env.ELECTRON_RENDERER_URL);
  } else {
    mainWindow.loadFile(join(__dirname, "../renderer/index.html"));
  }

  mainWindow.once("ready-to-show", () => {
    mainWindow?.show();
    // 显式开启：启动时附加 OPEN_DEVTOOLS=1 环境变量自动打开 DevTools
    if (process.env.OPEN_DEVTOOLS === "1") {
      mainWindow?.webContents.openDevTools({ mode: "bottom" });
    }
  });

  mainWindow.on("closed", () => {
    mainWindow = null;
  });
}

app.whenReady().then(() => {
  createWindow();
  registerIpcHandlers();
  createMenu();
  createTray();

  app.on("activate", () => {
    if (BrowserWindow.getAllWindows().length === 0) {
      createWindow();
    }
  });
});

app.on("window-all-closed", () => {
  if (process.platform !== "darwin") {
    app.quit();
  }
});

// macOS 点 Dock 图标时恢复窗口
app.on("activate", () => {
  if (BrowserWindow.getAllWindows().length === 0) {
    createWindow();
  }
});
