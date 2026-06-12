# ============================================
# 瑞幸咖啡展示网页 - 域名 & DNS & SSL 配置
# ============================================

## 推荐域名
- 主站: `luckin-coffee.cn` (或 `.com.cn`)
- 已注册? ⬜ 待确认

---

## 方案 A: Vercel (推荐)

### 1. 添加自定义域名
```
Vercel Dashboard → luckin-coffee → Settings → Domains
添加: luckin-coffee.cn
```

### 2. DNS 配置 (在域名服务商处操作)

| 类型 | 名称 | 值 | 说明 |
|------|------|----|------|
| A | @ | `76.76.21.21` | Vercel 根域名 |
| CNAME | www | `cname.vercel-dns.com` | WWW 子域名 |

或使用 Vercel Nameservers (推荐):
```
NS: ns1.vercel-dns.com
NS: ns2.vercel-dns.com
```

### 3. SSL
- Vercel 自动颁发 Let's Encrypt 证书
- 强制 HTTPS 自动跳转
- HSTS 默认开启

---

## 方案 B: Cloudflare Pages (备选)

### 1. 添加自定义域名
```
Cloudflare Dashboard → Pages → luckin-coffee → Custom domains
添加: luckin-coffee.cn
```

### 2. DNS 配置 (需要 NS 接入 Cloudflare)
- 将域名 NS 改为 Cloudflare:
  ```
  NS: dns1.cloudflare.com
  NS: dns2.cloudflare.com
  ```
- 或使用 CNAME (需要 Cloudflare SaaS):
  ```
  CNAME www → luckin-coffee.pages.dev
  ```

### 3. SSL
- Cloudflare 自动提供边缘证书
- SSL/TLS 模式: Full (strict)

---

## CDN 配置

### Vercel Edge Network
- 自动全球 CDN，无需额外配置
- 默认覆盖 100+ 全球节点
- 智能路由 + 自动图片优化

### Cloudflare CDN
- 全球 330+ 数据中心
- 启用 Argo Smart Routing (可选，$5/月)
- 启用自动压缩 (Brotli):
  ```
  Speed → Optimization → Brotli: ON
  ```

---

## 缓存策略

| 资源 | Cache-Control | CDN 缓存 |
|------|---------------|---------|
| HTML | `no-cache, must-revalidate` | 不缓存 |
| JS/CSS (带 hash) | `public, max-age=31536000, immutable` | 1年 |
| 图片 | `public, max-age=86400` | 1天 |
| 字体 | `public, max-age=2592000` | 30天 |

---

## 验证清单

- [ ] 域名已注册并验证所有权
- [ ] DNS 记录已配置
- [ ] SSL 证书已生效 (https:// 可访问)
- [ ] 强制 HTTPS 跳转正常
- [ ] www 子域名跳转到根域名
- [ ] 缓存策略命中率 > 90%
- [ ] 全球 CDN 节点正常
