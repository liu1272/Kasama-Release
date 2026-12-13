#
# 运行镜像（不在镜像里编译）：放入**预编译好的 Linux 单二进制**。
# 构建前把 linux 发行包解压出的 `kasama` 二进制放到本文件同目录，然后：
#   docker compose up -d --build
#
FROM python:3.12-slim-bookworm
ARG TARGETARCH=amd64
# 常用工具：ripgrep / curl / vim + recon 常备件。Node 从 NodeSource 装 20.x。
RUN sed -i 's|deb.debian.org|mirrors.tuna.tsinghua.edu.cn|g; s|security.debian.org|mirrors.tuna.tsinghua.edu.cn|g' /etc/apt/sources.list.d/debian.sources 2>/dev/null || true; \
    apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates ripgrep curl wget vim git jq unzip \
      dnsutils iputils-ping netcat-openbsd inetutils-telnet whois nmap \
      sqlmap \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*
# 预装 Playwright MCP 与 CLI + chromium
RUN npm install -g @playwright/mcp@latest @playwright/cli@latest playwright@latest \
    && playwright-cli --help \
    && playwright install --with-deps chromium \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
# 预编译好的 Linux 单二进制（放到同目录，命名为 kasama）
COPY kasama /app/kasama
COPY start.sh /app/start.sh
RUN chmod +x /app/kasama /app/start.sh
# data/（jwt.key + 运行时数据）持久化点
VOLUME ["/app/data"]
EXPOSE 8790 8799
ENTRYPOINT ["/app/start.sh"]
CMD ["-addr", ":8790", "-proxy", ":8799"]
