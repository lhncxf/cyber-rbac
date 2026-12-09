import { ipcMain, app, shell } from "electron";

export function registerAppHandlers(): void {
  ipcMain.handle("app:getVersion", () => app.getVersion());
  ipcMain.handle("app:getPlatform", () => process.platform);
  ipcMain.handle("app:openExternal", (_e, url: string) => shell.openExternal(url));
  ipcMain.handle("app:openPath", (_e, path: string) => shell.openPath(path));
}
