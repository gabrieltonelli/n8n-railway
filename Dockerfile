FROM docker.n8n.io/n8nio/n8n:1.107.4

USER root

# Crear el directorio y asegurar permisos correctos
RUN mkdir -p /home/node/.n8n \
    && chown -R node:node /home/node/.n8n

USER node

CMD ["n8n", "start"]
