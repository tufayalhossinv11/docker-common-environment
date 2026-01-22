# Docker Common Environment

A shared local development environment providing MySQL, PostgreSQL, Redis, and their management GUIs.

## 🚀 Quick Start

### 1. Standard Environment (MySQL + PHPMyAdmin + Redis)
Starts the default services found in typical AMP stacks.
```bash
docker compose up -d
```

### 2. PostgreSQL Environment (PostgreSQL + pgAdmin)
Use the `pgsql` profile to include PostgreSQL services. This can conflict-free alongside the standard stack.
```bash
docker compose --profile pgsql up -d
```

## 🛠 Services

| Service | Hostname | Port | Credentials (Default) | Notes |
|---------|----------|------|-----------------------|-------|
| **MySQL** | `common-mysql` | `3306` | User: `root`<br>Pass: `secret` | |
| **PHPMyAdmin** | `localhost` | `8080` | Server: `common-mysql`<br>Pass: `secret` | Web UI for MySQL |
| **Redis** | `common-redis` | `6379` | - | |
| **PostgreSQL**| `common-pgsql` | `5432` | User: `postgres`<br>Pass: `secret` | Requires `--profile pgsql` |
| **pgAdmin4** | `localhost` | `5050` | User: `admin@admin.com`<br>Pass: `root` | Web UI for Postgres. Requires `--profile pgsql` |

## ⚙️ Configuration

Environment variables are managed in `.env` (custom overrides) and the `envs/` directory (defaults).

- **MySQL Config**: `envs/mysql.env`
- **PostgreSQL Config**: `envs/pgsql.env`

To override defaults locally (e.g., ports), create a `.env` file from the example:
```bash
cp .env.example .env
```