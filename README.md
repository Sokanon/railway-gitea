# Gitea

One-click deploy of [Gitea](https://about.gitea.com/) on Railway -- a lightweight, self-hosted Git service.

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/template/TEMPLATE_CODE)

## What's Included

- **Gitea** -- full-featured Git hosting with web UI, issue tracking, pull requests, and CI/CD (Gitea Actions)
- **SQLite database** -- zero-config, stored in the persistent volume
- **Persistent volume** -- repositories, database, and configuration survive redeployments

## Features

- Git repository hosting with web interface
- Issue tracking and project boards
- Pull requests with code review
- Gitea Actions (CI/CD, GitHub Actions compatible)
- Built-in package registry (npm, Docker, Maven, etc.)
- OAuth2 / LDAP / SAML authentication
- Webhook integrations
- Lightweight (runs on minimal resources)

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `GITEA__server__DOMAIN` | Public domain for Gitea | Auto-detected from `RAILWAY_PUBLIC_DOMAIN` |
| `GITEA__server__ROOT_URL` | Full public URL | Auto-configured |
| `GITEA__server__HTTP_PORT` | HTTP port | `3000` |
| `GITEA__database__DB_TYPE` | Database type | `sqlite3` |
| `GITEA__service__DISABLE_REGISTRATION` | Disable public registration | `false` |
| `GITEA__mailer__ENABLED` | Enable email notifications | `false` |

## Post-Deployment

1. Generate a public domain for the service
2. Visit `https://<your-domain>` to access Gitea
3. Complete the initial setup (admin account creation)
4. Create repositories and start pushing code

## Optional: PostgreSQL Backend

For larger installations, switch from SQLite to PostgreSQL by adding a PostgreSQL service and setting:

```
GITEA__database__DB_TYPE=postgres
GITEA__database__HOST=${{Postgres.RAILWAY_PRIVATE_DOMAIN}}:5432
GITEA__database__NAME=gitea
GITEA__database__USER=postgres
GITEA__database__PASSWD=${{Postgres.PGPASSWORD}}
```

## Volume

Data is persisted at `/data`. This includes:
- Git repositories
- SQLite database
- LFS objects
- Avatars and attachments
- Configuration

## Links

- [Gitea Documentation](https://docs.gitea.com/)
- [Configuration Cheat Sheet](https://docs.gitea.com/administration/config-cheat-sheet)
- [Source Code](https://github.com/go-gitea/gitea)
