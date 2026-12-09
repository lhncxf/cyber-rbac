import { ipcMain, BrowserWindow } from "electron";

import { registerAppHandlers } from "./app";
import { registerWindowHandlers } from "./window";
import { registerStorageHandlers } from "./storage";

export function registerIpcHandlers(): void {
  registerAppHandlers();
  registerWindowHandlers();
  registerStorageHandlers();
}
