FROM gitea/gitea:latest

ENV GITEA__server__HTTP_PORT=3000
ENV GITEA__server__DOMAIN=${RAILWAY_PUBLIC_DOMAIN}
ENV GITEA__server__ROOT_URL=https://${RAILWAY_PUBLIC_DOMAIN}
ENV GITEA__database__DB_TYPE=sqlite3
ENV GITEA__database__PATH=/data/gitea/gitea.db

CMD ["/usr/bin/entrypoint"]
