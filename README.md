# Kasama · 官方发行版

> 本仓库为**公开发行仓**，只存放发行物与**脱敏后的部署文档**。源码与内部开发文档不在此仓库。

- 下载：见 [Releases](../../releases)
- 部署：[`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md)
- 使用：[`docs/USAGE.md`](docs/USAGE.md)

**当前版本：7.1.0**

## 产品简介

Kasama 是 LLM 全自动渗透测试平台：用户只给「目标 + scope + 预算 + 模式」，由 LLM 自主完成侦察、打点、利用、横向、收口。请在已授权范围内使用。

## 两种部署方式

| 方式 | 适合 | 文档 |
|---|---|---|
| **Docker** | 一键起 postgres + 平台两个容器，环境隔离 | 见下方 |
| **单二进制** | 已有 PostgreSQL，直接跑一个二进制 | 见下方 |

### 方式一：Docker

```bash
cp .env.example .env        # 填 POSTGRES_PASSWORD + LLM 配置
docker compose up -d --build
```

### 方式二：单二进制

下载 Releases 中对应平台的二进制，配置 PostgreSQL 后直接运行。详见 [`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md)。

## 下载哪个包

| 平台 | 文件 |
|---|---|
| Linux x64 | `kasama-7.1.0-linux-amd64.tar.gz` |
| Windows x64 | `kasama-7.1.0-windows-amd64.tar.gz` |
