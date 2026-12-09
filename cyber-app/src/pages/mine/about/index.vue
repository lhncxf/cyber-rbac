<template>
  <view class="page page--padding">
    <wd-card>
      <view class="about__header">
        <image class="about__logo" src="/static/images/logo.png" mode="aspectFit" />
        <view class="about__info">
          <text class="about__app-title">cyber-app</text>
          <text class="about__app-version">版本 {{ version }}</text>
        </view>
      </view>

      <view class="about__intro">
        <text class="about__intro-title">项目介绍</text>
        <text class="about__intro-desc">
          一个基于 uni-app + Vue 3 + TypeScript 的移动端模板，内置主题系统与 wot-design-uni
          组件库。
        </text>
      </view>
    </wd-card>

    <wd-card title="仓库" custom-style="margin-top: 20rpx">
      <wd-collapse v-model="collapseActive" accordion>
        <wd-collapse-item title="Web 前端" name="web">
          <wd-cell-group border>
            <wd-cell
              title="cyber-pc"
              icon="desktop"
              title-width="400rpx"
              value="简介"
              clickable
              @click="openProjectIntro('cyber-pc')"
            />
          </wd-cell-group>
        </wd-collapse-item>

        <wd-collapse-item title="移动端" name="mobile">
          <wd-cell-group border>
            <wd-cell
              title="cyber-app"
              icon="mobile"
              title-width="400rpx"
              value="简介"
              clickable
              @click="openProjectIntro('cyber-app')"
            />
          </wd-cell-group>
        </wd-collapse-item>

        <wd-collapse-item title="后端" name="backend">
          <wd-cell-group border>
            <wd-cell
              title="cyber-nest"
              icon="server"
              title-width="400rpx"
              value="简介"
              clickable
              @click="openProjectIntro('cyber-nest')"
            />
          </wd-cell-group>
        </wd-collapse-item>
      </wd-collapse>
    </wd-card>

    <view class="about__footer">
      <text class="about__copyright">Copyright {{ getYear() }} 赛博开源组织</text>
      <text class="about__copyright about__copyright--sub">All Rights Reserved</text>
    </view>

    <wd-popup v-model="introPopupVisible" position="bottom">
      <view class="about__popup">
        <view class="about__popup-title">{{ currentProject?.title }}</view>
        <view v-if="currentProject?.stack" class="about__popup-stack">
          技术栈：{{ currentProject.stack }}
        </view>
        <view v-if="currentProject?.summary" class="about__popup-summary">
          {{ currentProject.summary }}
        </view>
        <view class="about__popup-action">
          <wd-button block @click="goCurrentProjectRepo">去仓库</wd-button>
        </view>
      </view>
    </wd-popup>
  </view>
</template>

<script lang="ts" setup>
const version = ref(import.meta.env.VITE_APP_VERSION);
const collapseActive = ref<string[]>(["web"]);

type ProjectIntroKey = "cyber-pc" | "cyber-app" | "cyber-nest";

type ProjectIntroItem = {
  title: string;
  stack: string;
  summary: string;
  repoUrl: string;
};

const projectIntros: Record<ProjectIntroKey, ProjectIntroItem> = {
  "cyber-pc": {
    title: "cyber-pc",
    stack: "Vue 3.5 + Vite 7 + TypeScript + Element Plus",
    summary:
      "极简开箱即用的企业级后台管理模板，内置用户/角色/菜单/部门等基础模块，支持动态路由与按钮/数据权限，并提供暗黑模式、国际化与代码生成等能力。",
    repoUrl: "https://github.com/your-org/cyber-pc",
  },
  "cyber-app": {
    title: "cyber-app",
    stack: "uni-app + Vue 3 + TypeScript + UnoCSS + wot-design-uni",
    summary:
      "跨平台移动端模板，内置代码规范与工程化工具链，适配 H5 与微信小程序等多端场景，并提供可复用的基础/业务组件体系。",
    repoUrl: "https://github.com/your-org/cyber-app",
  },
  "cyber-nest": {
    title: "cyber-nest",
    stack: "Node.js 20+ + NestJS 11 + TypeScript + TypeORM + JWT + Redis + MySQL",
    summary:
      "基于 NestJS 的企业级权限管理系统后端，提供完整的 RBAC 权限体系与用户/角色/菜单等核心模块，支持 JWT 与 Redis Token 两种会话模式。",
    repoUrl: "https://github.com/your-org/cyber-nest",
  },
};

const introPopupVisible = ref(false);
const currentProjectKey = ref<ProjectIntroKey>("cyber-pc");
const currentProject = computed(() => projectIntros[currentProjectKey.value]);

const openProjectIntro = (key: ProjectIntroKey) => {
  currentProjectKey.value = key;
  introPopupVisible.value = true;
};

const goCurrentProjectRepo = () => {
  if (!currentProject.value) return;
  openUrl(currentProject.value.repoUrl);
};
const getYear = () => {
  return new Date().getFullYear();
};

const openUrl = (url: string) => {
  // #ifdef H5
  window.open(url, "_blank");
  // #endif

  // #ifndef H5
  uni.setClipboardData({ data: url });
  // #endif
};

const copyText = (text: string) => {
  uni.setClipboardData({ data: text });
};

onMounted(() => {
  // #ifdef MP-WEIXIN
  const appVersion = uni.getSystemInfoSync().appVersion;
  if (appVersion) {
    version.value = appVersion;
  }
  // #endif
});
</script>

<style lang="scss" scoped>
.page {
  :deep(.wd-cell__title) {
    max-width: 360rpx;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
}

.about__header {
  display: flex;
  align-items: center;
  padding: 20rpx;
}

.about__logo {
  width: 120rpx;
  height: 120rpx;
  margin-right: 16rpx;
}

.about__info {
  flex: 1;
}

.about__app-title {
  display: block;
  margin-bottom: 8rpx;
  font-size: 32rpx;
  font-weight: 700;
}

.about__app-version {
  display: block;
  font-size: 24rpx;
  color: var(--color-text-secondary);
}

.about__intro-title {
  display: block;
  margin-bottom: 8rpx;
  font-size: 28rpx;
  font-weight: 500;
}

.about__intro-desc {
  display: block;
  font-size: 24rpx;
  line-height: 1.6;
  color: var(--color-text-secondary);
}

.about__intro {
  padding: 0 20rpx 20rpx;
}

.about__footer {
  padding: 32rpx 0;
  text-align: center;
}

.about__copyright {
  display: block;
  font-size: 24rpx;
  color: var(--color-text-placeholder);

  &--sub {
    margin-top: 8rpx;
  }
}

.about__popup {
  padding: 24rpx;
}

.about__popup-title {
  font-size: 32rpx;
  font-weight: 700;
}

.about__popup-stack,
.about__popup-summary {
  margin-top: 12rpx;
  font-size: 26rpx;
  color: var(--color-text-secondary);
}

.about__popup-action {
  margin-top: 20rpx;
}
</style>
