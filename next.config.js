/** @type {import('next').NextConfig} */
const nextConfig = {
  // ⚡ 关键：启用完全静态导出（无 Node 服务端）
  output: 'export',

  // SSG 模式下图片需关闭优化（运行时依赖 Node 端）
  images: {
    unoptimized: true,
    // 如需远程图片，在此配置：
    // remotePatterns: [
    //   { protocol: 'https', hostname: 'images.luckin-coffee.cn' },
    // ],
  },

  // 不生成尾部斜杠
  trailingSlash: false,

  // Brotli 压缩
  compress: true,

  // 生产环境 basePath（如部署在子路径）
  // basePath: '',

  // React 严格模式
  reactStrictMode: true,

  // 编译优化
  compiler: {
    // 移除 console (生产)
    removeConsole: process.env.NODE_ENV === 'production'
      ? { exclude: ['error', 'warn'] }
      : false,
  },
};

module.exports = nextConfig;
