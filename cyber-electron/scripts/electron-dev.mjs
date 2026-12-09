/**
 * Electron 开发编排脚本
 * 替代 electron-vite dev，用原生 Vite 8 的 watch/build 模式启动 Electron
 *
 * 流程：
 * 1. 启动 Renderer 开发服务器（HMR）
 * 2. 以 watch 模式构建 Main 和 Preload
 * 3. 等 Main + Preload 都完成首次构建后，spawn Electron 并加载 Renderer URL
 */
import { build, createServer } from "vite";
import { spawn } from "node:child_process";
import electronPath from "electron";
import { join } from "node:path";

// 模块作用域：让 SIGINT/SIGTERM 处理器也能访问到 electron 子进程
let electronProcess = null;

async function start() {
  // 1. 启动 Renderer 开发服务器
  const server = await createServer({
    configFile: "vite.renderer.config.ts",
    mode: "development",
  });
  await server.listen();
  const rendererUrl = `http://localhost:${server.config.server.port}`;
  console.log(`[electron-dev] Renderer dev server: ${rendererUrl}`);

  let mainReady = false;
  let preloadReady = false;

  function onBundleReady() {
    if (!mainReady || !preloadReady) return;
    if (electronProcess) {
      // Windows 下 kill() 只终止主进程，子进程（renderer/gpu 等）会残留，需要用 taskkill /T /F 整棵杀掉
      if (process.platform === "win32") {
        spawn("taskkill", ["/pid", electronProcess.pid, "/T", "/F"], { stdio: "ignore" });
      } else {
        electronProcess.kill();
      }
      electronProcess = null;
    }
    startElectron(rendererUrl);
  }

  function startElectron(url) {
    console.log("[electron-dev] Starting Electron...");
    electronProcess = spawn(
      electronPath,
      [join(process.cwd(), "out/main/index.cjs")],
      {
        stdio: "inherit",
        env: {
          ...process.env,
          ELECTRON_RENDERER_URL: url,
        },
      },
    );

    electronProcess.on("close", (code) => {
      console.log(`[electron-dev] Electron exited (code ${code})`);
      electronProcess = null;
    });
  }

  // 2. Main 进程 — watch 构建
  const mainWatcher = await build({
    configFile: "vite.main.config.ts",
    build: { watch: {} },
    mode: "development",
  });
  mainWatcher.on("event", (e) => {
    if (e.code === "BUNDLE_END") {
      mainReady = true;
      console.log("[electron-dev] Main process built");
      onBundleReady();
    }
  });

  // 3. Preload — watch 构建
  const preloadWatcher = await build({
    configFile: "vite.preload.config.ts",
    build: { watch: {} },
    mode: "development",
  });
  preloadWatcher.on("event", (e) => {
    if (e.code === "BUNDLE_END") {
      preloadReady = true;
      console.log("[electron-dev] Preload script built");
      onBundleReady();
    }
  });
}

start().catch((err) => {
  console.error("[electron-dev] Error:", err);
  process.exit(1);
});

// 主进程收到 SIGINT/SIGTERM（Ctrl+C / 进程结束）时，递归杀掉 Electron 进程树，避免子进程残留
function killElectronTree() {
  if (electronProcess && process.platform === "win32") {
    spawn("taskkill", ["/pid", electronProcess.pid, "/T", "/F"], { stdio: "ignore" });
  } else if (electronProcess) {
    electronProcess.kill();
  }
}

process.on("SIGINT", () => {
  killElectronTree();
  process.exit(0);
});
process.on("SIGTERM", () => {
  killElectronTree();
  process.exit(0);
});
