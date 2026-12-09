import { registerAs } from "@nestjs/config";

export default registerAs("oss", () => ({
  type: (process.env.OSS_TYPE || "minio") as "aliyun" | "minio" | "local",

  // 上传限制
  upload: {
    // 单文件大小上限（字节）；超过全局 body 解析上限的大文件会被提前拦截
    maxFileSize: Number(process.env.OSS_UPLOAD_MAX_SIZE) || 50 * 1024 * 1024,
    // 允许的文件扩展名白名单（空数组表示不限制）
    allowedExtensions: (process.env.OSS_UPLOAD_ALLOWED_EXTENSIONS || "jpg,jpeg,png,gif")
      .split(",")
      .map((e) => e.trim().toLowerCase())
      .filter((e) => e.length > 0),
  },

  minio: {
    // ⚠️ 敏感信息已脱敏(xxxx):原先硬编码的服务器地址与访问密钥已移除,
    //    请通过环境变量 OSS_MINIO_ENDPOINT / OSS_MINIO_ACCESS_KEY / OSS_MINIO_SECRET_KEY 配置你自己的 MinIO
    endpoint: process.env.OSS_MINIO_ENDPOINT || "xxxx",
    accessKey: process.env.OSS_MINIO_ACCESS_KEY || "xxxx",
    secretKey: process.env.OSS_MINIO_SECRET_KEY || "xxxx",
    bucketName: process.env.OSS_MINIO_BUCKET || "public",
    customDomain: process.env.OSS_MINIO_CUSTOM_DOMAIN || "",
  },

  aliyun: {
    endpoint: process.env.OSS_ALIYUN_ENDPOINT || "oss-cn-hangzhou.aliyuncs.com",
    accessKeyId: process.env.OSS_ALIYUN_ACCESS_KEY_ID || "",
    accessKeySecret: process.env.OSS_ALIYUN_ACCESS_KEY_SECRET || "",
    bucketName: process.env.OSS_ALIYUN_BUCKET || "",
  },

  local: {
    storagePath: process.env.OSS_LOCAL_STORAGE_PATH || "./uploads/",
  },
}));
