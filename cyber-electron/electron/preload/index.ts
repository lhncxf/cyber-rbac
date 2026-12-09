import { contextBridge, ipcRenderer, shell } from "electron";

const electronAPI = {
  /** 获取应用版本号 */
  getAppVersion: (): Promise<string> => ipcRenderer.invoke("app:getVersion"),

  /** 获取运行平台 */
  getPlatform: (): Promise<string> => ipcRenderer.invoke("app:getPlatform"),

  /** 用系统默认浏览器打开 URL */
  openExternal: (url: string): Promise<void> => ipcRenderer.invoke("app:openExternal", url),

  /** 在系统文件管理器中打开路径 */
  openPath: (path: string): Promise<string> => ipcRenderer.invoke("app:openPath", path),

  // ── 窗口控制 ──
  minimizeWindow: (): void => ipcRenderer.send("window:minimize"),
  maximizeWindow: (): void => ipcRenderer.send("window:maximize"),
  closeWindow: (): void => ipcRenderer.send("window:close"),
  isMaximized: (): Promise<boolean> => ipcRenderer.invoke("window:isMaximized"),

  // ── 本地存储 ──
  storeGet: (key: string): Promise<unknown> => ipcRenderer.invoke("store:get", key),
  storeSet: (key: string, value: unknown): Promise<void> =>
    ipcRenderer.invoke("store:set", key, value),
  storeDelete: (key: string): Promise<void> => ipcRenderer.invoke("store:delete", key),
};

contextBridge.exposeInMainWorld("electronAPI", electronAPI);
