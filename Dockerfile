FROM node:22-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends curl ca-certificates procps \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json manifest.json acp.js bridge.js dashboard.js enhanced.js sessions.js standalone.js index.js updater.js NOTICE ./
COPY ui ./ui

ENV PATH="/root/.local/bin:${PATH}" \
    AGY_ACP_PORT=8770

# 不在镜像内分发官方 agy 二进制；首次启动时自动从官方源安装到持久化卷 /root/.local/bin/agy
CMD ["sh", "-c", "set -e; if ! command -v agy >/dev/null 2>&1; then echo '[agy-acp] Installing official agy CLI...'; curl -fsSL https://antigravity.google/cli/install.sh | bash; fi; exec node /app/standalone.js"]
