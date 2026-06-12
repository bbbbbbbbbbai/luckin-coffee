# 瑞幸咖啡展示网页 — DevOps 部署指南

## 技术栈
- **框架**: Next.js 14 (SSG 纯静态导出)
- **样式**: Tailwind CSS
- **部署**: Vercel (主) / Cloudflare Pages (备)
- **CI/CD**: GitHub Actions
- **域名**: luckin-coffee.cn (待定)

---

## 项目结构
```
luckin-coffee/
├── ci/pipeline.yml          # GitHub Actions CI/CD
├── vercel.json              # Vercel 部署配置
├── wrangler.toml            # Cloudflare Pages 配置
├── dns/DOMAIN.md            # 域名 & DNS & SSL 完整方案
├── docker/                  # Docker 方案 (已归档, Vercel 方案下无需)
├── nginx/                   # Nginx 配置 (已归档)
└── .envs/                   # 环境变量
```

---

## 开发流程

```bash
# 本地开发
npm install
npm run dev        # http://localhost:3000

# 模拟构建 (SSG)
npm run build
# 输出目录: out/
```

---

## 部署流程

### 🚀 Vercel (一键)
1. 绑定 GitHub 仓库到 Vercel
2. Vercel 自动识别 `vercel.json` 配置
3. `git push` → 自动构建 → 自动部署
4. 分支 `main` → 生产, 其他分支 → 预览

### ☁️ Cloudflare Pages (备选)
1. Cloudflare Dashboard → Pages → Connect Git
2. Build: `next build`, Output: `out`
3. 域名 DNS 接入 Cloudflare, 自动 SSL

---

## CI/CD 流水线

```
Git Push
  ├── Lint & TypeCheck
  ├── Unit Tests
  ├── SSG Build (next build → export)
  ├── ┌─ main branch → Deploy Vercel (prod)
  │   └─ develop branch → Deploy Vercel (test)
  └── PR → Preview Deploy + Comment
```

---

## Next.js SSG 配置要点

`next.config.js`:
```js
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'export',           // 关键: 启用静态导出
  images: {
    unoptimized: true,        // SSG 必须
  },
  trailingSlash: false,
  compress: true,
};

module.exports = nextConfig;
```

---

## 性能目标

| 指标 | 目标 |
|------|------|
| Lighthouse Performance | ≥ 95 |
| First Contentful Paint | < 1.0s |
| Time to Interactive | < 1.5s |
| CDN 缓存命中率 | > 95% |
| SSL Rating | A+ |
| 全球可用性 | 99.9%+ |

---

## 需要前端配合
- [x] `next.config.js` 设置 `output: 'export'`
- [ ] 确认域名: `luckin-coffee.cn` 或其他
- [ ] Vercel 账号 + 项目授权

---

## Secret 变量 (GitHub Actions)

| Variable | 说明 |
|----------|------|
| `VERCEL_TOKEN` | Vercel API Token |
| `VERCEL_ORG_ID` | Vercel 组织 ID |
| `VERCEL_PROJECT_ID` | Vercel 项目 ID |
| `CLOUDFLARE_API_TOKEN` | Cloudflare API Token |
| `CLOUDFLARE_ACCOUNT_ID` | Cloudflare 账户 ID |
