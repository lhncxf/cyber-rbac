// https://unocss.nodejs.cn/guide/config-file
import {
  defineConfig,
  presetAttributify,
  presetIcons,
  presetUno,
  transformerDirectives,
  transformerVariantGroup,
} from "unocss";
import { readFileSync, readdirSync } from "node:fs";
import { resolve } from "node:path";

// 本地 SVG 图标目录
const iconsDir = resolve("src/assets/icons");

// 简单的本地 SVG 加载器，替代 @iconify/utils
function loadLocalSvgCollection() {
  const icons: Record<string, string> = {};
  try {
    const files = readdirSync(iconsDir).filter((f) => f.endsWith(".svg"));
    for (const file of files) {
      const name = file.replace(".svg", "");
      let svg = readFileSync(resolve(iconsDir, file), "utf-8");
      // 如果 fill 没有定义，则添加 fill="currentColor"
      if (!svg.includes('fill="')) {
        svg = svg.replace(/^<svg /, '<svg fill="currentColor" ');
      }
      icons[name] = svg;
    }
  } catch (e) {
    console.error("无法读取图标目录:", e);
  }
  return icons;
}

const localIcons = loadLocalSvgCollection();

// 生成 safelist
const generateSafeList = () => {
  return Object.keys(localIcons).map((name) => `i-svg:${name}`);
};

export default defineConfig({
  shortcuts: {
    "wh-full": "w-full h-full",
    "flex-center": "flex justify-center items-center",
    "flex-x-center": "flex justify-center",
    "flex-y-center": "flex items-center",
    "flex-x-start": "flex items-center justify-start",
    "flex-x-between": "flex items-center justify-between",
    "flex-x-end": "flex items-center justify-end",
  },
  theme: {
    colors: {
      primary: "var(--el-color-primary)",
      primary_dark: "var(--el-color-primary-light-5)",
    },
    breakpoints: Object.fromEntries(
      [640, 768, 1024, 1280, 1536, 1920, 2560].map((size, index) => [
        ["sm", "md", "lg", "xl", "2xl", "3xl", "4xl"][index],
        `${size}px`,
      ])
    ),
  },
  presets: [
    presetUno(),
    presetAttributify(),
    presetIcons({
      extraProperties: {
        display: "inline-block",
        width: "1em",
        height: "1em",
      },
      collections: {
        svg: localIcons,
      },
    }),
  ],
  safelist: generateSafeList(),
  transformers: [transformerDirectives(), transformerVariantGroup()],
});
