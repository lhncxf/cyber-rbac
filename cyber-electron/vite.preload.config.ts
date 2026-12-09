import { defineConfig } from "vite";
import { builtinModules } from "node:module";
import { resolve } from "path";

const external = [
  "electron",
  ...builtinModules,
  ...builtinModules.map((m) => `node:${m}`),
];

export default defineConfig({
  build: {
    outDir: "out/preload",
    lib: {
      entry: resolve(__dirname, "electron/preload/index.ts"),
      formats: ["cjs"],
      fileName: () => "index.cjs",
    },
    rollupOptions: {
      external: (id) =>
        external.some(
          (e) =>
            id === e ||
            id.startsWith(`${e}/`) ||
            id.startsWith(`node:${e}`) ||
            id.startsWith(`${e}?`),
        ),
    },
    minify: false,
    emptyOutDir: true,
  },
  resolve: {
    conditions: ["node"],
    mainFields: ["module", "jsnext:main", "jsnext"],
  },
  esbuild: {
    drop: ["console", "debugger"],
  },
});
