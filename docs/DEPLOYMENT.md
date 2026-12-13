# 部署指南

Kasama 提供两种部署方式：**Docker** 与 **单二进制**。二选一即可。

## 环境要求

- 单二进制方式：PostgreSQL 16 + pgvector（`pgvector/pgvector:pg16` 镜像或自建）
- Docker 方式：Docker + Docker Compose
- LLM：任意 OpenAI 兼容端点（如 DeepSeek）

---

## 方式一：Docker 部署

```bash
# 1. 配置环境变量
cp .env.example .env
# 编辑 .env：必填 POSTGRES_PASSWORD；LLM 填 OPENAI_API_KEY / KASAMA_LLM_* 等

# 2. 构建并启动（postgres + kasama 两个容器）
docker compose up -d --build

# 3. 查看状态
docker compose ps
```

- 服务端口：`8790`（API + UI）、`8799`（流量录制代理，仅本机）
- 数据卷：`pgdata`（PostgreSQL 数据）、`./data`、`./skills`
- 首次访问 `http://<host>:8790/setup` 设置管理员密码（登录名 `Kasama`）

> 镜像已内置常用工具（nmap / sqlmap / curl / Playwright 等）。弹药库/进攻技能等数据种子需另行配置。

---

## 方式二：单二进制部署

### 1. 准备 PostgreSQL

需要 PostgreSQL 16 + pgvector 扩展。可一键起容器：

```bash
docker run -d --name kasama-pg \
  -e POSTGRES_USER=kasama -e POSTGRES_PASSWORD='你的密码' -e POSTGRES_DB=kasama \
  -p 5432:5432 pgvector/pgvector:pg16
```

或使用自建 PostgreSQL，执行 `CREATE EXTENSION IF NOT EXISTS vector;`。

### 2. 下载并解压二进制

从 Releases 下载对应平台的包并解压，得到 `kasama`（Linux）或 `kasama.exe`（Windows）。

### 3. 配置环境变量并启动

```bash
export KASAMA_PG_DSN='postgres://kasama:密码@127.0.0.1:5432/kasama?sslmode=disable'
export OPENAI_API_KEY='sk-...'
export KASAMA_LLM_PROVIDER=openai
export KASAMA_LLM_MODEL=deepseek-chat
export KASAMA_LLM_BASE_URL='https://api.deepseek.com/v1'
export GODEBUG=http2client=0        # DeepSeek 需走 HTTP/1.1

./kasama -addr 127.0.0.1:8790 -proxy 127.0.0.1:8799
```

Windows 下可直接运行 `kasama.exe`（或双击 `start.bat`，带看门狗自动重启）。

### 4. 初始化

首次访问 `http://127.0.0.1:8790/setup` 设置管理员密码（登录名 `Kasama`）。

---

## 环境变量

| 变量 | 说明 |
|---|---|
| `KASAMA_PG_DSN` | PostgreSQL DSN（必需） |
| `OPENAI_API_KEY` / `ANTHROPIC_API_KEY` | LLM 凭据 |
| `KASAMA_LLM_PROVIDER` / `KASAMA_LLM_MODEL` / `KASAMA_LLM_BASE_URL` | LLM 端点 |
| `GODEBUG` | DeepSeek 需 `http2client=0` |

> 凭据只存于环境变量，不写入文件与日志。二进制已去符号（`-s -w -trimpath`）。
