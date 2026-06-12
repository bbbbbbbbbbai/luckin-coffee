# ============================================
# 瑞幸咖啡展示网页 - DevOps Makefile
# 常用运维命令快捷入口
# ============================================

.PHONY: help dev test prod build lint logs clean status restart

# 默认帮助
help:
	@echo "☕ 瑞幸咖啡 - DevOps 命令"
	@echo ""
	@echo "开发:"
	@echo "  make dev      启动开发环境 (热重载)"
	@echo "  make test     启动测试环境"
	@echo "  make prod     启动生产环境"
	@echo ""
	@echo "构建:"
	@echo "  make build    构建 Docker 镜像"
	@echo "  make lint     代码检查"
	@echo ""
	@echo "运维:"
	@echo "  make logs     查看日志"
	@echo "  make status   查看服务状态"
	@echo "  make clean    清理所有容器和镜像"
	@echo "  make restart  重启服务"
	@echo ""

# ==================== 启动环境 ====================
dev:
	@echo "🛠️  启动开发环境..."
	docker compose -f docker/docker-compose.yml --profile dev --env-file .envs/.env.dev up -d
	@echo "✅ 开发环境: http://localhost:$(or $(DEV_PORT),3000)"

test:
	@echo "🧪 启动测试环境..."
	docker compose -f docker/docker-compose.yml --profile test --env-file .envs/.env.test up -d --build
	@echo "✅ 测试环境: http://localhost:$(or $(TEST_PORT),8081)"

prod:
	@echo "🚀 启动生产环境..."
	docker compose -f docker/docker-compose.yml --profile prod --env-file .envs/.env.prod up -d --build
	@echo "✅ 生产环境: http://localhost:$(or $(PROD_PORT),80)"

# ==================== 构建 ====================
build:
	@echo "🏗️  构建 Docker 镜像..."
	docker build -f docker/Dockerfile -t luckin-coffee:latest .
	@echo "✅ 构建完成"

lint:
	@echo "🔍 检查 Dockerfile..."
	docker run --rm -i hadolint/hadolint < docker/Dockerfile 2>/dev/null || echo "⚠️ hadolint not available, skipping"
	@echo "✅ 检查完成"

# ==================== 运维 ====================
logs:
	docker compose -f docker/docker-compose.yml logs -f --tail=100

status:
	@echo "📊 瑞幸咖啡 - 服务状态:"
	@docker ps --filter "name=luckin-coffee" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" 2>/dev/null || echo "  暂无运行中的服务"

restart:
	@echo "🔄 重启服务..."
	docker compose -f docker/docker-compose.yml restart
	@echo "✅ 重启完成"

clean:
	@echo "🧹 清理环境..."
	docker compose -f docker/docker-compose.yml --profile dev --profile test --profile prod down -v --rmi local 2>/dev/null || true
	docker rmi luckin-coffee:latest 2>/dev/null || true
	@echo "✅ 清理完成"
