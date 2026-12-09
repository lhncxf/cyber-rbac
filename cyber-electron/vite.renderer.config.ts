import { defineConfig, loadEnv } from "vite";
import { resolve } from "path";
import vue from "@vitejs/plugin-vue";
import AutoImport from "unplugin-auto-import/vite";
import Components from "unplugin-vue-components/vite";
import { ElementPlusResolver } from "unplugin-vue-components/resolvers";
import UnoCSS from "unocss/vite";
import { mockDevServerPlugin } from "vite-plugin-mock-dev-server";
import { name, version } from "./package.json";

const pathSrc = resolve(__dirname, "src");

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd());

  return {
    root: pathSrc,
    base: "./", // Electron file:// 协议必须用相对路径
    // public 目录在项目根（root 是 src/，需显式指定）
    publicDir: resolve(__dirname, "public"),
    // envDir 指向项目根目录，因为 .env 文件在根目录而不是 src/
    envDir: resolve(__dirname),
    resolve: {
      alias: { "@": pathSrc },
    },
    css: {
      preprocessorOptions: {
        scss: { additionalData: `@use "@/styles/variables.scss" as *;` },
      },
    },
    server: {
      host: "0.0.0.0",
      port: +env.VITE_APP_PORT || 3000,
      proxy: {
        [env.VITE_APP_BASE_API]: {
          changeOrigin: true,
          target: env.VITE_APP_API_URL,
          rewrite: (path: string) =>
            path.replace(new RegExp(`^${env.VITE_APP_BASE_API}`), ""),
        },
      },
    },
    plugins: [
      vue(),
      UnoCSS(),
      ...(env.VITE_MOCK_DEV_SERVER === "true" ? [mockDevServerPlugin()] : []),
      AutoImport({
        imports: ["vue", "@vueuse/core", "pinia", "vue-router", "vue-i18n"],
        resolvers: [ElementPlusResolver({ importStyle: "sass" })],
        eslintrc: { enabled: false },
        vueTemplate: true,
        dts: false,
      }),
      Components({
        resolvers: [ElementPlusResolver({ importStyle: "sass" })],
        // dirs 是相对 vite root 的，root 设为 src/；这里给绝对路径避免 root 影响
        dirs: [resolve(pathSrc, "components"), resolve(pathSrc, "**/components")],
        dts: false,
      }),
    ],
    optimizeDeps: {
      include: [
        "vue",
        "vue-router",
        "element-plus",
        "pinia",
        "axios",
        "@vueuse/core",
        "codemirror-editor-vue3",
        "exceljs",
        "path-to-regexp",
        "echarts/core",
        "echarts/renderers",
        "echarts/charts",
        "echarts/components",
        "vue-i18n",
        "nprogress",
        "sortablejs",
        "qs",
        "vxe-table",
        "path-browserify",
        "lodash-es",
        "@element-plus/icons-vue",
        "element-plus/es",
        "element-plus/es/locale/lang/en",
        "element-plus/es/locale/lang/zh-cn",
        ...[
          "alert", "avatar", "backtop", "badge", "base", "breadcrumb",
          "breadcrumb-item", "button", "card", "cascader", "checkbox",
          "checkbox-group", "checkbox-button", "col", "color-picker",
          "config-provider", "collapse-transition", "date-picker",
          "descriptions", "descriptions-item", "dialog", "divider", "drawer",
          "dropdown", "dropdown-item", "dropdown-menu", "empty", "form",
          "form-item", "icon", "image", "image-viewer", "input",
          "input-number", "input-tag", "link", "loading", "menu",
          "menu-item", "message", "message-box", "notification", "option",
          "pagination", "popover", "progress", "radio", "radio-button",
          "radio-group", "row", "scrollbar", "select", "skeleton",
          "skeleton-item", "space", "step", "steps", "sub-menu", "switch",
          "tab-pane", "table", "table-column", "tabs", "tag", "text",
          "time-picker", "time-select", "timeline", "timeline-item",
          "tooltip", "tree", "tree-select", "upload", "watermark",
        ].map((c) => `element-plus/es/components/${c}/style/index`),
      ],
    },
    build: {
      outDir: resolve(__dirname, "out/renderer"),
      chunkSizeWarningLimit: 1200,
      reportCompressedSize: false,
      cssMinify: "lightningcss",
      rollupOptions: {
        input: { index: resolve(pathSrc, "index.html") },
        output: {
          entryFileNames: "js/[name].[hash].js",
          chunkFileNames: "js/[name].[hash].js",
          assetFileNames: (assetInfo) => {
            const assetName = assetInfo.names?.[0];
            if (!assetName) return "assets/[name].[hash][extname]";

            if (/\.(mp4|webm|ogg|mp3|wav|flac|aac)(\?.*)?$/i.test(assetName)) {
              return "media/[name].[hash].[ext]";
            }
            if (/\.(png|jpe?g|gif|svg)(\?.*)?$/.test(assetName)) {
              return "img/[name].[hash].[ext]";
            }
            if (/\.(woff2?|eot|ttf|otf)(\?.*)?$/i.test(assetName)) {
              return "fonts/[name].[hash].[ext]";
            }
            return "assets/[name].[hash].[ext]";
          },
        },
      },
    },
    define: {
      __APP_INFO__: JSON.stringify({
        pkg: { name, version },
        buildTimestamp: Date.now(),
      }),
    },
  };
});
