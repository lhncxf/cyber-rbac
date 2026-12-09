import { ipcMain, app } from "electron";
import { join } from "path";
import { readFileSync, writeFileSync, existsSync, mkdirSync } from "fs";

/** 用户数据目录下的存储文件路径 */
function getStorePath(): string {
  const userDataPath = app.getPath("userData");
  const storeDir = join(userDataPath, "store");
  if (!existsSync(storeDir)) {
    mkdirSync(storeDir, { recursive: true });
  }
  return join(storeDir, "app-data.json");
}

/** 读取本地存储 */
function readStore(): Record<string, unknown> {
  const storePath = getStorePath();
  if (!existsSync(storePath)) return {};
  try {
    const raw = readFileSync(storePath, "utf-8");
    return JSON.parse(raw);
  } catch {
    return {};
  }
}

/** 写入本地存储 */
function writeStore(data: Record<string, unknown>): void {
  const storePath = getStorePath();
  writeFileSync(storePath, JSON.stringify(data, null, 2), "utf-8");
}

export function registerStorageHandlers(): void {
  ipcMain.handle("store:get", (_e, key: string) => {
    const store = readStore();
    return store[key] ?? null;
  });

  ipcMain.handle("store:set", (_e, key: string, value: unknown) => {
    const store = readStore();
    store[key] = value;
    writeStore(store);
  });

  ipcMain.handle("store:delete", (_e, key: string) => {
    const store = readStore();
    delete store[key];
    writeStore(store);
  });
}
