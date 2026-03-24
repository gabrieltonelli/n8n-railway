# Imagen oficial estable de n8n

FROM docker.n8n.io/n8nio/n8n:latest

USER root

# Crear el directorio y asegurar permisos correctos
RUN mkdir -p /home/node/.n8n \
    && chown -R node:node /home/node/.n8n && npm install -g x
# Puerto que usa n8n
EXPOSE 5678

USER node

CMD ["n8n", "start"]